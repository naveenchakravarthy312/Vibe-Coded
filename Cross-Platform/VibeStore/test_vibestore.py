#!/usr/bin/env python3
"""Unit tests for VibeStore core engine and headless CLI."""

from __future__ import annotations

import hashlib
import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

APP_DIR = Path(__file__).resolve().parent
if str(APP_DIR) not in sys.path:
    sys.path.insert(0, str(APP_DIR))

import vibestore_core as vc  # noqa: E402


def _sample_catalog_dict(sha256: str = "a" * 64) -> dict:
    return {
        "schema_version": 1,
        "repo": "naveenchakravarthy312/Vibe-Coded",
        "updated_at": "2026-12-08T19:00:00Z",
        "apps": [
            {
                "id": "notepad-linux",
                "name": "Scratchpad",
                "platform": "linux",
                "version": "1.2.0",
                "package_id": "vibe-notepad",
                "summary": "Zero-chrome scratchpad",
                "asset_name": "vibe-notepad-linux.deb",
                "download_url": "https://github.com/naveenchakravarthy312/Vibe-Coded/releases/latest/download/vibe-notepad-linux.deb",
                "sha256": sha256,
                "updated_at": "2026-12-08T19:00:00Z",
            },
            {
                "id": "tigerjython-companion",
                "name": "TigerJython Companion",
                "platform": "vscode",
                "version": "1.0.0",
                "package_id": "tigerjython-companion.tigerjython-companion",
                "summary": "TigerJython extension",
                "asset_name": "tigerjython-companion.vsix",
                "download_url": "https://github.com/naveenchakravarthy312/Vibe-Coded/releases/latest/download/tigerjython-companion.vsix",
                "sha256": sha256,
                "updated_at": "2026-12-08T19:00:00Z",
            },
            {
                "id": "deskterm",
                "name": "DeskTerm",
                "platform": "android",
                "version": "1.0",
                "package_id": "com.aistudio.deskterm.qrvm",
                "summary": "SSH terminal",
                "asset_name": "deskterm-android.apk",
                "download_url": "https://github.com/naveenchakravarthy312/Vibe-Coded/releases/latest/download/deskterm-android.apk",
                "sha256": sha256,
                "updated_at": "2026-12-08T19:00:00Z",
            },
        ],
    }


class VibeStoreCoreTests(unittest.TestCase):
    def test_version_comparison(self) -> None:
        self.assertEqual(vc.compare_versions("1.0", "1.0.0"), 0)
        self.assertEqual(vc.compare_versions("v1.0.0", "1.0.1"), -1)
        self.assertEqual(vc.compare_versions("1.2.0-1", "1.2.0"), 0)
        self.assertEqual(vc.compare_versions("2.0.0", "1.9.9"), 1)
        self.assertEqual(vc.compare_versions("1.0.0-beta", "1.0.0"), -1)

    def test_parse_dpkg_and_vscode_outputs(self) -> None:
        dpkg_out = "vibe-notepad\tinstalled\t1.1.0\nvibe-megapad\tdeinstall\t1.0.0\n"
        parsed_dpkg = vc.parse_dpkg_query_output(dpkg_out)
        self.assertIn("vibe-notepad", parsed_dpkg)
        self.assertEqual(parsed_dpkg["vibe-notepad"].version, "1.1.0")
        self.assertNotIn("vibe-megapad", parsed_dpkg)

        code_out = "ms-python.python@2026.1.0\ntigerjython-companion.tigerjython-companion@1.0.0\n"
        parsed_code = vc.parse_vscode_extensions_output(code_out)
        self.assertEqual(
            parsed_code["tigerjython-companion.tigerjython-companion"].version,
            "1.0.0",
        )

    def test_host_filtering(self) -> None:
        cat = vc.Catalog.from_dict(_sample_catalog_dict())
        linux_only = vc.filter_host_apps(cat.apps, host_platform="linux", include_vscode=False)
        self.assertEqual([a.id for a in linux_only], ["notepad-linux"])
        linux_plus_code = vc.filter_host_apps(cat.apps, host_platform="linux", include_vscode=True)
        self.assertEqual([a.id for a in linux_plus_code], ["notepad-linux", "tigerjython-companion"])

    def test_offline_cache_fallback(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            cache_file = Path(tmp) / "catalog.json"
            cache_file.write_text(json.dumps(_sample_catalog_dict()), encoding="utf-8")
            with mock.patch("urllib.request.urlopen", side_effect=OSError("offline")):
                cat, used_cache, msg = vc.sync_catalog(
                    catalog_url="https://example.invalid/catalog.json",
                    cache_path=cache_file,
                )
            self.assertTrue(used_cache)
            self.assertIn("Offline cache fallback", msg)
            self.assertEqual(len(cat.apps), 3)

    def test_sha256_verification_rejects_mismatch_and_accepts_valid(self) -> None:
        payload = b"dummy deb payload"
        good_hash = hashlib.sha256(payload).hexdigest()
        bad_hash = "0" * 64

        class _FakeResp:
            headers = {"Content-Length": str(len(payload))}

            def __init__(self) -> None:
                self._pos = 0

            def read(self, n: int = -1) -> bytes:
                if self._pos >= len(payload):
                    return b""
                chunk = payload[self._pos:] if n < 0 else payload[self._pos:self._pos + n]
                self._pos += len(chunk)
                return chunk

            def __enter__(self) -> "_FakeResp":
                return self

            def __exit__(self, *args: object) -> None:
                return None

        with tempfile.TemporaryDirectory() as tmp:
            cat_bad = vc.Catalog.from_dict(_sample_catalog_dict(bad_hash))
            with mock.patch("urllib.request.urlopen", return_value=_FakeResp()):
                with self.assertRaises(vc.ChecksumError):
                    vc.download_and_verify(cat_bad.apps[0], dest_dir=Path(tmp))

            cat_good = vc.Catalog.from_dict(_sample_catalog_dict(good_hash))
            with mock.patch("urllib.request.urlopen", return_value=_FakeResp()):
                out = vc.download_and_verify(cat_good.apps[0], dest_dir=Path(tmp))
            self.assertTrue(out.is_file())
            self.assertEqual(vc.compute_sha256(out), good_hash)


if __name__ == "__main__":
    unittest.main()
