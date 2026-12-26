#!/usr/bin/env python3
"""LAN Auto-Discovery, HTTP sync client, persistent config, and offline retry queue for Rally Sync."""

from __future__ import annotations

import json
import os
import socket
import sys
import tempfile
import threading
import time
import urllib.error
import urllib.request
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Any, Optional

DEFAULT_HTTP_PORT = 18765
DEFAULT_DISCOVERY_PORT = 18766
DISCOVERY_MAGIC = b"RALLY_TIMER_DISCOVER_V1"


def _atomic_write_json(target: Path, payload: Any) -> None:
    """Atomically serialize JSON via a unique temporary file in the target directory."""
    target.parent.mkdir(parents=True, exist_ok=True)
    tmp_path: Optional[Path] = None
    try:
        with tempfile.NamedTemporaryFile(
            mode="w",
            encoding="utf-8",
            dir=str(target.parent),
            prefix=f".{target.name}.",
            suffix=".tmp",
            delete=False,
        ) as fh:
            tmp_path = Path(fh.name)
            fh.write(json.dumps(payload, indent=2) + "\n")
            fh.flush()
        os.replace(tmp_path, target)
    except Exception:
        if tmp_path is not None:
            try:
                tmp_path.unlink(missing_ok=True)
            except OSError:
                pass
        raise


def get_config_dir() -> Path:
    if sys.platform == "win32":
        base = Path(os.environ.get("APPDATA", Path.home() / "AppData" / "Roaming"))
        cfg = base / "VibeRallySync"
    else:
        base = Path(os.environ.get("XDG_CONFIG_HOME", Path.home() / ".config"))
        cfg = base / "vibe-rally-sync"
    cfg.mkdir(parents=True, exist_ok=True)
    return cfg


@dataclass
class DiscoveredPhone:
    host: str
    port: int
    device: str = "Android"
    version: str = ""
    record_count: int = 0

    @property
    def base_url(self) -> str:
        return f"http://{self.host}:{self.port}"


@dataclass
class SyncConfig:
    phone_host: str = ""
    phone_port: int = DEFAULT_HTTP_PORT
    player_name: str = ""
    poll_interval_sec: float = 2.0
    always_watch: bool = False
    watch_steam_screenshots: bool = True
    default_camera: str = ""
    default_transmission: str = ""
    dark_mode: bool = True

    @classmethod
    def load(cls, path: Optional[Path] = None) -> "SyncConfig":
        cfg_path = path or (get_config_dir() / "config.json")
        if not cfg_path.is_file():
            return cls()
        try:
            data = json.loads(cfg_path.read_text(encoding="utf-8"))
            valid = {f for f in cls.__dataclass_fields__}
            filtered = {k: v for k, v in data.items() if k in valid}
            return cls(**filtered)
        except Exception:
            return cls()

    def save(self, path: Optional[Path] = None) -> None:
        cfg_path = path or (get_config_dir() / "config.json")
        _atomic_write_json(cfg_path, asdict(self))


def _broadcast_targets() -> list[str]:
    targets = ["255.255.255.255"]
    try:
        # Infer local subnet broadcast (e.g., 192.168.1.255)
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
            s.connect(("8.8.8.8", 80))
            local_ip = s.getsockname()[0]
        parts = local_ip.split(".")
        if len(parts) == 4:
            subnet_bcast = f"{parts[0]}.{parts[1]}.{parts[2]}.255"
            if subnet_bcast not in targets:
                targets.append(subnet_bcast)
    except OSError:
        pass
    return targets


def discover_rally_timer_devices(
    timeout_sec: float = 1.2,
    discovery_port: int = DEFAULT_DISCOVERY_PORT,
    extra_targets: Optional[list[str]] = None,
) -> list[DiscoveredPhone]:
    """Broadcast UDP discovery beacon and return any responding Rally Timer Android devices."""
    found: dict[tuple[str, int], DiscoveredPhone] = {}
    targets = list(extra_targets) if extra_targets is not None else _broadcast_targets()

    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    except OSError:
        return []

    try:
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
        sock.settimeout(0.25)
        for target in targets:
            try:
                sock.sendto(DISCOVERY_MAGIC, (target, discovery_port))
            except OSError:
                continue

        deadline = time.monotonic() + timeout_sec
        while time.monotonic() < deadline:
            try:
                data, (src_ip, _) = sock.recvfrom(1024)
            except socket.timeout:
                continue
            except OSError:
                break
            try:
                payload = json.loads(data.decode("utf-8", errors="ignore"))
                if payload.get("service") != "rally-timer":
                    continue
                port = int(payload.get("port", DEFAULT_HTTP_PORT))
                phone = DiscoveredPhone(
                    host=src_ip,
                    port=port,
                    device=str(payload.get("device", "Android")),
                    version=str(payload.get("version", "")),
                    record_count=int(payload.get("recordCount", 0)),
                )
                found[(src_ip, port)] = phone
            except (ValueError, TypeError):
                continue
    finally:
        sock.close()

    return list(found.values())


def parse_host_port(raw: str, default_port: int = DEFAULT_HTTP_PORT) -> tuple[str, int]:
    cleaned = raw.strip().removeprefix("http://").removeprefix("https://").split("/")[0].strip()
    if not cleaned:
        return "", default_port
    if ":" in cleaned:
        host, port_s = cleaned.rsplit(":", 1)
        try:
            return host.strip(), int(port_s.strip())
        except ValueError:
            return host.strip(), default_port
    return cleaned, default_port


class RallySyncClient:
    """Handles health checks, auto-discovery, stage-time pushes, and persistent offline queuing."""

    def __init__(
        self,
        config_dir: Optional[Path] = None,
        timeout_sec: float = 3.0,
    ) -> None:
        self.config_dir = config_dir or get_config_dir()
        self.config_dir.mkdir(parents=True, exist_ok=True)
        self.queue_path = self.config_dir / "queue.json"
        self.history_path = self.config_dir / "history.json"
        self.timeout_sec = timeout_sec
        self.connected_phone: Optional[DiscoveredPhone] = None
        self._io_lock = threading.RLock()
        self._flush_lock = threading.Lock()

    def check_health(self, host: str, port: int = DEFAULT_HTTP_PORT) -> Optional[DiscoveredPhone]:
        if not host:
            return None
        url = f"http://{host}:{port}/health"
        req = urllib.request.Request(url, method="GET")
        try:
            with urllib.request.urlopen(req, timeout=self.timeout_sec) as resp:
                if resp.status != 200:
                    return None
                data = json.loads(resp.read().decode("utf-8"))
                if data.get("service") != "rally-timer":
                    return None
                phone = DiscoveredPhone(
                    host=host,
                    port=int(data.get("port", port)),
                    device=str(data.get("device", "Android")),
                    version=str(data.get("version", "")),
                    record_count=int(data.get("recordCount", 0)),
                )
                self.connected_phone = phone
                return phone
        except Exception:
            return None

    def resolve_phone(
        self,
        configured_host: str = "",
        configured_port: int = DEFAULT_HTTP_PORT,
        discovery_port: int = DEFAULT_DISCOVERY_PORT,
    ) -> Optional[DiscoveredPhone]:
        # 1. Try existing connected phone first
        if self.connected_phone is not None:
            alive = self.check_health(self.connected_phone.host, self.connected_phone.port)
            if alive is not None:
                return alive
            self.connected_phone = None

        # 2. Try configured manual/cached host
        if configured_host:
            host, port = parse_host_port(configured_host, configured_port)
            alive = self.check_health(host, port)
            if alive is not None:
                return alive

        # 3. Auto-discover on LAN via UDP beacon
        discovered = discover_rally_timer_devices(timeout_sec=1.0, discovery_port=discovery_port)
        if discovered:
            self.connected_phone = discovered[0]
            return discovered[0]
        return None

    def post_payload(
        self,
        payload: dict[str, Any],
        phone: Optional[DiscoveredPhone] = None,
    ) -> tuple[bool, str, dict[str, Any]]:
        """Send a stage-time JSON payload to the Android Rally Timer app.

        Returns `(success, status_code_label, response_dict)`.
        """
        target = phone or self.connected_phone
        if target is None:
            return False, "offline", {"error": "No Rally Timer phone reachable on LAN"}

        url = f"{target.base_url}/api/v1/stage-time"
        raw = json.dumps(payload).encode("utf-8")
        req = urllib.request.Request(
            url,
            data=raw,
            headers={"Content-Type": "application/json; charset=utf-8"},
            method="POST",
        )
        try:
            with urllib.request.urlopen(req, timeout=self.timeout_sec) as resp:
                body = json.loads(resp.read().decode("utf-8"))
                status = str(body.get("status", "saved"))
                return True, status, body
        except urllib.error.HTTPError as e:
            try:
                body = json.loads(e.read().decode("utf-8"))
            except Exception:
                body = {"error": str(e)}
            return False, f"http_{e.code}", body
        except Exception as e:
            self.connected_phone = None
            return False, "offline", {"error": str(e)}

    # ------------------------------------------------------------------
    # Offline Queue & Local History Persistence
    # ------------------------------------------------------------------
    def load_queue(self) -> list[dict[str, Any]]:
        with self._io_lock:
            if not self.queue_path.is_file():
                return []
            try:
                data = json.loads(self.queue_path.read_text(encoding="utf-8"))
                return data if isinstance(data, list) else []
            except Exception:
                return []

    def _save_queue(self, items: list[dict[str, Any]]) -> None:
        with self._io_lock:
            _atomic_write_json(self.queue_path, items)

    def enqueue(self, payload: dict[str, Any]) -> int:
        with self._io_lock:
            items = self.load_queue()
            key = payload.get("dedupeKey")
            if key and any(item.get("dedupeKey") == key for item in items):
                return len(items)
            items.append(payload)
            self._save_queue(items)
            return len(items)

    def flush_queue(self, phone: Optional[DiscoveredPhone] = None) -> tuple[int, int]:
        """Attempt to send all queued offline runs. Returns `(sent_count, remaining_count)`."""
        with self._flush_lock:
            items = self.load_queue()
            if not items:
                return 0, 0
            target = phone or self.connected_phone
            if target is None:
                return 0, len(items)

            sent = 0
            processed_keys: set[str] = set()
            processed_without_key: list[dict[str, Any]] = []
            for payload in items:
                ok, status, resp = self.post_payload(payload, phone=target)
                if ok:
                    sent += 1
                    self.append_history(payload, status=status, response=resp)
                elif status == "offline":
                    break
                else:
                    # Permanent payload error — drop from queue and log
                    self.append_history(payload, status=status, response=resp)

                key = payload.get("dedupeKey")
                if key:
                    processed_keys.add(str(key))
                else:
                    processed_without_key.append(payload)

            with self._io_lock:
                current = self.load_queue()
                remaining: list[dict[str, Any]] = []
                for item in current:
                    key = item.get("dedupeKey")
                    if key and str(key) in processed_keys:
                        continue
                    if not key and item in processed_without_key:
                        processed_without_key.remove(item)
                        continue
                    remaining.append(item)
                self._save_queue(remaining)
                return sent, len(remaining)

    def send_or_queue(
        self,
        payload: dict[str, Any],
        configured_host: str = "",
        configured_port: int = DEFAULT_HTTP_PORT,
        discovery_port: int = DEFAULT_DISCOVERY_PORT,
    ) -> tuple[str, dict[str, Any]]:
        """Send payload immediately if phone is reachable; otherwise save to offline retry queue.

        Returns `(outcome, response_dict)` where outcome is `"saved"`, `"duplicate"`, `"queued"`, or `"error"`.
        """
        phone = self.resolve_phone(
            configured_host=configured_host,
            configured_port=configured_port,
            discovery_port=discovery_port,
        )
        if phone is not None:
            ok, status, resp = self.post_payload(payload, phone=phone)
            if ok:
                self.append_history(payload, status=status, response=resp)
                # Flush any older queued runs too
                self.flush_queue(phone=phone)
                return status, resp
            if status != "offline":
                self.append_history(payload, status=status, response=resp)
                return "error", resp

        qlen = self.enqueue(payload)
        self.append_history(payload, status="queued", response={"queueLength": qlen})
        return "queued", {"queueLength": qlen}

    def append_history(
        self,
        payload: dict[str, Any],
        status: str,
        response: Optional[dict[str, Any]] = None,
    ) -> None:
        with self._io_lock:
            entries = self.load_history()
            entries.insert(
                0,
                {
                    "timestamp": time.strftime("%Y-%m-%d %H:%M:%S"),
                    "stageName": payload.get("stageName", "Active Session Stage"),
                    "rallyName": payload.get("rallyName", ""),
                    "formattedTime": payload.get("formattedTime", ""),
                    "carName": payload.get("carName", ""),
                    "status": status,
                    "isPersonalBest": bool((response or {}).get("isPersonalBest", False)),
                },
            )
            entries = entries[:100]
            _atomic_write_json(self.history_path, entries)

    def load_history(self) -> list[dict[str, Any]]:
        with self._io_lock:
            if not self.history_path.is_file():
                return []
            try:
                data = json.loads(self.history_path.read_text(encoding="utf-8"))
                return data if isinstance(data, list) else []
            except Exception:
                return []
