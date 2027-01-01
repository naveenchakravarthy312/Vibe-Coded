# ProDesk Relay

Tiny, headless, zero-framework **LAN Relay / Inbox** web app built with the **Python 3 standard library only** (`ThreadingHTTPServer`, `sqlite3`, Server-Sent Events, UDP Wake-on-LAN).

Designed as a lightweight companion to KDE Connect for `prodesk` (`192.168.2.66:8083`) — solving the one thing peer-to-peer tools can't: **dropping notes, links, screenshots, and files to devices that aren't awake at the same time**.

- **Zero dependencies** — no pip packages, no Node.js, no Docker (~15–25 MB RAM).
- **Matte-dark responsive UI** — matches `YT-Downloader-Web`; works on phones, tablets, macOS, Windows, and Linux with zero client install.
- **Spinning-HDD friendly** — zero idle polling writes; reachability pings are cached in RAM and run only while a browser tab is connected; expiry cleanup runs at startup, throttled after mutations, or every 6 hours.
- **Default port `8083`** — stays clear of `:80` (AdGuard Home), `:445` (Samba), `:8080` (File Browser Private), `:8081` (File Browser Shared), `:8082` (YT-Downloader-Web), `:9090` (Cockpit), and `:16992` (Intel ISM).

---

## Quick Start (Local Test)

```bash
python3 server.py --data-dir ./tmp-data --port 8083
```

Open `http://localhost:8083` (or `http://192.168.2.66:8083` on your LAN).

---

## Deploy on `prodesk` (`192.168.2.66`)

1. Copy this directory to `/home/prodesk/prodesk-relay`:
   ```bash
   scp -r Linux/ProDesk-Relay prodesk@192.168.2.66:/home/prodesk/prodesk-relay
   ```
2. Install and enable the systemd service (runs as non-root `prodesk` user; systemd creates `/var/lib/prodesk-relay` via `StateDirectory=`):
   ```bash
   sudo cp /home/prodesk/prodesk-relay/prodesk-relay.service /etc/systemd/system/
   sudo systemctl daemon-reload
   sudo systemctl enable --now prodesk-relay
   sudo systemctl status prodesk-relay
   ```
3. *(Optional)* Enable a LAN auth token by editing `/etc/systemd/system/prodesk-relay.service` and uncommenting:
   ```ini
   Environment=RELAY_TOKEN=your-strong-secret
   ```
   Then reload and restart:
   ```bash
   sudo systemctl daemon-reload && sudo systemctl restart prodesk-relay
   ```

> Existing services on `prodesk` (`AdGuardHome`, `filebrowser`, `yt-downloader-web`, `smbd`, `cockpit`) are completely untouched.

---

## CLI Flags & Environment Variables

| Flag | Env Var | Default | Description |
| --- | --- | --- | --- |
| `--host` | `RELAY_HOST` | `0.0.0.0` | Interface to bind |
| `--port` | `RELAY_PORT` | `8083` | TCP port |
| `--data-dir` | `RELAY_DATA_DIR` | `/var/lib/prodesk-relay` | SQLite DB (`relay.db`) + `uploads/` directory |
| `--token` | `RELAY_TOKEN` | *(off)* | Optional shared secret token for `/api/*` |
| `--retention-days` | `RELAY_RETENTION_DAYS` | `14` | Expiry days for unpinned active items |
| `--done-retention-hours` | `RELAY_DONE_RETENTION_HOURS` | `24` | Grace period before unpinned done items are cleaned up |
| `--max-upload-mb` | `RELAY_MAX_UPLOAD_MB` | `50` | Maximum uploaded file size (MB) |
| `--ytdlp-url` | `RELAY_YTDLP_URL` | `http://192.168.2.66:8082` | Optional YT-Downloader-Web base URL |
| `--ytdlp-token` | `RELAY_YTDLP_TOKEN` | *(none)* | Optional bearer token for YT-Downloader-Web |
| `--probe-interval` | `RELAY_PROBE_INTERVAL` | `45` | Reachability cache interval (seconds) |

---

## REST API & SSE Reference

When `RELAY_TOKEN` is set, supply it via `Authorization: Bearer <token>`, `X-Auth-Token: <token>`, or `?token=<token>`.

| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/health` | `{ok, version, auth_required}` (unauthenticated) |
| `GET` | `/api/state` | Full snapshot (`items`, `devices`, `settings`, `server`) |
| `GET` | `/api/events` | Server-Sent Events stream (`snapshot`, `item_created`, `item_updated`, `item_deleted`, `devices_updated`, `settings_updated`, `cleanup`) |
| `GET` | `/api/items` | Filter with `?target=`, `include_done=0\|1`, `include_shared=0\|1`, `kind=text\|url\|file`, `pinned=1`, `q=`, `limit=` |
| `POST` | `/api/items` | Create note/URL/file via JSON (`{content, sender_device, target_device, pinned, file_name?, file_data_base64?, file_mime?}`) or `multipart/form-data` |
| `POST` | `/api/items/<id>/done` | Set/mark done (`{"done": true\|false}`; defaults to `true`) |
| `POST` | `/api/items/<id>/pin` | Set/toggle pin (`{"pinned": true\|false}`; omits body to toggle) |
| `POST` | `/api/items/<id>/ytdlp` | Forward YouTube / YT Music item URL directly to configured YT-Downloader-Web |
| `DELETE` | `/api/items/<id>` | Delete item and remove stored file |
| `GET` | `/api/files/<id>` | Download uploaded file (`?inline=1` for safe raster images only; always `nosniff` + path confinement) |
| `GET` | `/api/devices` | List devices with cached reachability + unread counts (`?refresh=1` to re-probe) |
| `POST` | `/api/devices` | Create or upsert a device (`name`, `ip`, `mac`, `broadcast`, `probe_port`) |
| `PUT` / `POST` | `/api/devices/<id>` | Update device |
| `DELETE` | `/api/devices/<id>` | Delete non-shared device |
| `POST` | `/api/devices/<id>/wake` | Send Wake-on-LAN UDP magic packet |
| `GET` / `POST` | `/api/settings` | Read or update retention, upload limit, and YT-Downloader-Web settings |
| `POST` | `/api/cleanup` | Run expiry + orphan-file cleanup immediately |

---

## `curl` Examples

### Drop a note to a sleeping PC
```bash
curl -X POST http://192.168.2.66:8083/api/items \
  -H 'Content-Type: application/json' \
  -d '{"content":"Finish tax PDF tomorrow","sender_device":"Redmi Note 13","target_device":"hphouse"}'
```

### Push a link (with optional auth token)
```bash
curl -X POST http://192.168.2.66:8083/api/items \
  -H 'Authorization: Bearer YOUR_TOKEN' \
  -H 'Content-Type: application/json' \
  -d '{"content":"https://music.youtube.com/watch?v=dQw4w9WgXcQ","sender_device":"KDE Plasma","target_device":"Any / Shared"}'
```

### Upload a file
```bash
curl -X POST http://192.168.2.66:8083/api/items \
  -F 'sender_device=MacBook Air' \
  -F 'target_device=hphouse' \
  -F 'content=Router backup' \
  -F 'file=@./backup.tar.gz'
```

### Fetch unread items for `hphouse`
```bash
curl 'http://192.168.2.66:8083/api/items?target=hphouse&include_done=0&include_shared=1'
```

### Wake a device
```bash
curl -X POST http://192.168.2.66:8083/api/devices/hphouse/wake
```

### Watch live events via SSE
```bash
curl -N http://192.168.2.66:8083/api/events
```

### Future Client Hook Idea (KDE Plasma / Android HTTP Shortcuts)
Point a KDE shortcut, cron job, or Android Share-Sheet app (e.g. *HTTP Shortcuts*) at `POST http://192.168.2.66:8083/api/items` with `content`, `sender_device`, and `target_device` — any open browser tab receives it instantly via SSE.

---

## Keyboard Shortcuts

| Shortcut | Action |
| --- | --- |
| `Ctrl + Enter` | Send drop from composer |
| `Ctrl + V` | Paste text or screenshot image anywhere in **Inbox** |
| `/` | Jump to **History** search |
| `1` / `2` / `3` / `4` / `5` | Switch tabs (**Inbox** / **History** / **Devices** / **Screen Time** / **Sync**) |
| `Esc` | Close open modal |
| `?` | Show shortcut help |

---

## Desktop Sync (VS Code & Wallpaper)

Server-authoritative sync watches `--sync-dir` (default `/home/prodesk/shared/sync`) every `--sync-poll-seconds` (`5s`) using stat-only scans (zero disk writes when idle; SHA-256 recomputed only when size/mtime changes):

```text
/home/prodesk/shared/sync/
├── wallpaper/
│   └── current.jpg          # (or .png/.jpeg/.webp; newest image picked if no current.*)
└── vscode/
    ├── settings.json        # Theme, font, editor settings (NO tokens or API keys!)
    ├── keybindings.json     # Optional
    ├── snippets/            # Optional (*.json, *.code-snippets)
    ├── extensions.txt       # Marketplace extension IDs (# comments allowed)
    └── vsix/                # Local *.vsix extensions (auto-installed with --force)
```

- **Endpoints:** `GET /api/sync/manifest`, `GET /api/sync/file/<rel_path>`, `POST /api/sync/upload` (respects `RELAY_TOKEN` auth).
- **SSE Event:** `sync_updated` broadcasts `{ revision, changed_paths, updated_at }` over `/api/events`.
- **Systemd hardening note:** `prodesk-relay.service` sets `ProtectHome=read-only`, so `server.py` can read `/home/prodesk/shared/sync` immediately. To enable `POST /api/sync/upload` (for `relay_agent.py seed-vscode`), uncomment `ReadWritePaths=/var/lib/prodesk-relay /home/prodesk/shared/sync` in `prodesk-relay.service` (or upload files over SMB `smb://192.168.2.66/shared/sync/` / File Browser `:8081`).
- **Agent CLI:**
  ```bash
  python3 agent/relay_agent.py sync-desktop --dry-run
  python3 agent/relay_agent.py seed-vscode --dry-run
  ```
  Enable automatic sync in `~/.config/prodesk-relay-agent/config.json` by setting `"desktop_sync_enabled": true`.
- **Security reminder:** Do **not** store tokens, passwords, or API keys in `shared/sync/vscode/settings.json` because `/home/prodesk/shared` is accessible on the home LAN.

---

## Tests

```bash
python3 -m py_compile server.py agent/relay_agent.py
node --check static/app.js
python3 test_relay.py
python3 -m unittest agent/test_agent.py
```
