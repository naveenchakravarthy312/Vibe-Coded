# YT-Downloader Web (Headless Server Edition)

Headless, zero-Qt edition of **YT-Downloader** with a responsive flat-charcoal Web UI that can be accessed from phones, tablets, and desktops anywhere on your local network.

- **Zero GUI or web-framework dependencies** — uses Python's standard library (`ThreadingHTTPServer` + Server-Sent Events) so it runs on any headless Linux server with only `python3`, `yt-dlp`, `ffmpeg`, and a JavaScript runtime.
- **Smart Playlist Sync (enabled by default)** — matches existing files by YouTube ID or title across languages, prunes unlisted tracks (Trash-first when available), re-indexes tracks with two-pass collision-safe renaming, downloads only missing songs, and skips unavailable tracks instead of aborting.
- **Always embeds artist/author metadata** via `FFmpegMetadata`.
- **Network-friendly UI** — live progress, speed, ETA, and streaming console logs across all connected devices, plus a built-in server folder browser and direct `Play` / `Save` file streaming.

---

## 1. Prerequisites & System Dependencies

### Ubuntu / Debian

Install Python 3, FFmpeg (`ffmpeg` + `ffprobe`), and `curl`:

```bash
sudo apt update
sudo apt install -y python3 ffmpeg curl
```

### Install an Up-to-Date `yt-dlp`

Distro packages (`apt install yt-dlp`) frequently fall behind YouTube changes and can fail with `HTTP Error 403: Forbidden`. Installing the official standalone zipapp to `/usr/local/bin/yt-dlp` is recommended — [`engine.py`](engine.py) automatically detects `/usr/local/bin/yt-dlp` and loads it natively ahead of any older distro package:

```bash
sudo curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp
sudo chmod a+rx /usr/local/bin/yt-dlp
/usr/local/bin/yt-dlp --version
```

*(Alternative: install into a virtual environment or user site-packages via `pip install -r requirements.txt`.)*

### Install a JavaScript Runtime (Required for YouTube)

Modern `yt-dlp` requires a JS runtime (`deno` recommended, or `node` / `bun` / `quickjs`) to solve YouTube extraction challenges. [`engine.py`](engine.py) automatically finds `deno` (including `~/.deno/bin/deno`), `node`, `bun`, and `quickjs` even under minimal `systemd` `PATH`s.

**Option A — Deno (recommended by yt-dlp):**

```bash
curl -fsSL https://deno.land/install.sh | sh
```

**Option B — Node.js:**

```bash
sudo apt install -y nodejs
```

---

## 2. Copy the App to Your Server

From your workstation, copy `Linux/YT-Downloader-Web` to `/opt/yt-downloader-web` on your server (or clone the repository directly on the server):

```bash
# Example using scp from your local machine:
scp -r Linux/YT-Downloader-Web user@YOUR_SERVER_IP:/tmp/yt-downloader-web

# On the server:
sudo mv /tmp/yt-downloader-web /opt/yt-downloader-web
sudo chown -R "$USER:$USER" /opt/yt-downloader-web
```

Create your media destination directory if it does not already exist:

```bash
sudo mkdir -p /srv/media/Music
sudo chown -R "$USER:$USER" /srv/media/Music
```

---

## 3. Test Running Manually

Start the server in the foreground to verify everything works:

```bash
cd /opt/yt-downloader-web
python3 server.py --host 0.0.0.0 --port 8080 --default-dir /srv/media/Music
```

You should see output like:

```text
YT-Downloader Web Server listening on 0.0.0.0:8080
  Local:   http://localhost:8080
  Network: http://192.168.1.42:8080
```

Open `http://192.168.1.42:8080` (using the IP printed by your server) from any phone, laptop, or desktop on the same network. Press `Ctrl+C` to stop the test run.

### CLI Options & Environment Variables

| Flag | Environment Variable | Default | Description |
| --- | --- | --- | --- |
| `--host` | `YTDLP_WEB_HOST` | `0.0.0.0` | Network interface to bind (`0.0.0.0` for LAN access, `127.0.0.1` for localhost only) |
| `--port` | `YTDLP_WEB_PORT` | `8080` | TCP port to listen on |
| `--default-dir` | `YTDLP_WEB_DIR` | `~/Music` | Initial destination folder shown in the UI |
| `--root-dir` | `YTDLP_WEB_ROOT` | *(unrestricted)* | Optional jail restricting folder browsing, downloads, and `/api/file` to this directory tree |
| `--config` | `YTDLP_WEB_CONFIG` | `~/.config/yt-dlp-downloader-web/state.json` | File where last URL, destination folder, and format are persisted |
| `--token` | `YTDLP_WEB_TOKEN` | *(disabled)* | Optional shared secret token required to access `/api/*` |
| `--cookies-file` | `YTDLP_COOKIES_FILE` | *(none)* | Optional path to a Netscape `cookies.txt` file for YouTube authentication (also uploadable from **Manage → YouTube cookies**) |
| `--cookies-browser` | `YTDLP_COOKIES_BROWSER` | `none` | Optional browser to read cookies from (`auto`, `firefox`, `chrome`, `chromium`, `brave`, `edge`, `vivaldi`, `opera`) |

> **Tip (YouTube "Sign in to confirm you're not a bot"):** On a headless server without a desktop browser, export your YouTube cookies in Netscape `cookies.txt` format from a desktop browser and upload it under **Manage → YouTube cookies** (saved with `0600` permissions next to `state.json`).

**Recommended hardened LAN example** (restricts browsing/downloads to `/srv/media` and prompts devices once for a token):

```bash
python3 server.py \
  --host 0.0.0.0 \
  --port 8080 \
  --default-dir /srv/media/Music \
  --root-dir /srv/media \
  --token "choose-a-strong-passphrase"
```

---

## 4. Run as a Background `systemd` Service

1. Edit [`yt-downloader-web.service`](yt-downloader-web.service) and replace `YOUR_USER` (and paths/options if needed):

   ```ini
   [Unit]
   Description=YT-Downloader Headless LAN Web Server
   After=network-online.target
   Wants=network-online.target

   [Service]
   Type=simple
   User=naveen
   WorkingDirectory=/opt/yt-downloader-web
   ExecStart=/usr/bin/python3 /opt/yt-downloader-web/server.py --host 0.0.0.0 --port 8080
   Environment=YTDLP_WEB_DIR=/srv/media/Music
   # Optional hardening:
   # Environment=YTDLP_WEB_ROOT=/srv/media
   # Environment=YTDLP_WEB_TOKEN=change-me
   Restart=on-failure
   RestartSec=3

   [Install]
   WantedBy=multi-user.target
   ```

2. Install, enable on boot, and start the service:

   ```bash
   sudo cp /opt/yt-downloader-web/yt-downloader-web.service /etc/systemd/system/yt-downloader-web.service
   sudo systemctl daemon-reload
   sudo systemctl enable --now yt-downloader-web
   ```

3. Verify it is running and check logs:

   ```bash
   sudo systemctl status yt-downloader-web
   journalctl -u yt-downloader-web -f
   ```

> **Note:** Run the service as the user whose home directory contains `~/.deno/bin/deno` (if using Deno) and that has write permission to your destination folder.

---

## 5. Firewall Setup (Allow LAN Devices)

If your server runs a firewall, allow TCP port `8080` (or your chosen `--port`) **only from your local network** rather than the open internet.

### UFW (Ubuntu / Debian)

```bash
# Typical home LAN subnet (adjust if your router uses 10.0.0.0/8 or 172.16.0.0/12)
sudo ufw allow from 192.168.0.0/16 to any port 8080 proto tcp
sudo ufw status
```

### firewalld (Fedora / RHEL / Rocky / Alma)

```bash
sudo firewall-cmd --permanent --add-rich-rule='rule family="ipv4" source address="192.168.0.0/16" port protocol="tcp" port="8080" accept'
sudo firewall-cmd --reload
```

---

## 6. Using the Web UI

### Download Tab

1. **Paste a URL** (playlist or single video).
2. **Choose a destination folder** on the server — type a path directly or click **Browse** to navigate server directories and create new subfolders.
3. **Select a format profile:**
   - `Best Available (Video + Audio merged)`
   - `1080p MP4`
   - `720p MP4`
   - `Best Audio (Native / No Re-encode)`
   - `Audio Only (MP3 320kbps)`
   - `Audio Only (FLAC)`
4. **Click Download** (or press `Enter`). All connected browsers on the network display live progress, speed, ETA, and logs simultaneously over SSE.
5. **Click `+ Watch`** to save the current URL, folder, and format straight into the **Manage** tab.
6. **Access downloaded media** from any device by clicking **Files** → **Play** (streams with HTTP `Range` support) or **Save** (downloads the file to your device).

### Manage Tab (Auto-Sync & Watched Playlists)

1. Open the **Manage** tab (or press `2` when not typing in an input).
2. Add one or more playlists under **Watched Playlists** (choosing name, URL, server folder, format, and whether to remove unlisted local files or only download missing tracks).
3. Under **Auto-Sync Schedule**, enable **Keep enabled playlists updated automatically**, pick a check interval (`15m`, `1h`, `6h`, `24h`, or custom minutes), and click **Save Settings**.
4. The server checks all enabled playlists sequentially on schedule, re-indexes shifted tracks, downloads any missing songs, and records each playlist's last sync time and status. You can also trigger **Sync All Now** or per-playlist **Sync** anytime.

### Keyboard Shortcuts

| Shortcut | Action |
| --- | --- |
| `Enter` | Start download (when URL field is focused) |
| `Esc` | Close modal / form → cancel active download |
| `1` / `2` | Switch between **Download** and **Manage** tabs (when not typing) |
| `Ctrl+B` | Open server folder browser |
| `Ctrl+O` | Open destination media files list |
| `Ctrl+L` | Toggle output logs (mobile view) |
| `Ctrl+K` | Clear output logs |
| `Ctrl+P` | Toggle Playlist mode |
| `Ctrl+N` | Toggle track numbering (when Sync is off) |
| `Ctrl+S` | Toggle Smart Playlist Sync |
| `F1` | Toggle shortcuts reference |

---

## 7. Maintenance & Troubleshooting

### Updating `yt-dlp`

YouTube changes frequently; whenever downloads start failing with `403` or extraction errors, update `/usr/local/bin/yt-dlp` and restart the service:

```bash
sudo /usr/local/bin/yt-dlp -U
sudo systemctl restart yt-downloader-web
```

### Running the Self-Tests

Verify the server and engine locally on the machine:

```bash
cd /opt/yt-downloader-web
python3 test_web.py
```

### Common Issues

- **Can't open the page from a phone or another PC:** Confirm the server was started with `--host 0.0.0.0`, verify the server's LAN IP (`hostname -I`), and check your firewall rules (Step 5).
- **Footer shows `ffmpeg: missing`:** Install FFmpeg (`sudo apt install -y ffmpeg`) so both `ffmpeg` and `ffprobe` are on `PATH`, then restart the service.
- **Footer shows `js: none` or YouTube returns `HTTP 403`:** Install `deno` or `nodejs` (Step 1), ensure `/usr/local/bin/yt-dlp` is up to date, and restart the service.
- **`Cannot create destination path` / permission denied:** Ensure the `User=` configured in `yt-downloader-web.service` owns or has write permissions on the destination directory (`sudo chown -R <user>:<user> /path/to/Music`).
- **Sync Mode deleted a file accidentally:** When `gio trash` or same-filesystem XDG Trash (`~/.local/share/Trash/files`) is available, pruned files are moved to Trash first; otherwise they are permanently deleted. Use dedicated subfolders per playlist (e.g. `/srv/media/Music/Offline`).
