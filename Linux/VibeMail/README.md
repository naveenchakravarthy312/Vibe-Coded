# VibeMail

A production-ready, **zero-chrome** Linux desktop email client built with **Python** and **PyQt6**, engineered specifically for **Kubuntu / KDE Plasma** (Wayland & X11).

VibeMail implements the **Vibe-Coding Desktop Design System** without deviation: matte `#141414` charcoal canvas, zero menu bars or toolbars, zero borders or splitter handles, strict `24px` viewport margins and pane gutters, muted slate `#323842` selection highlights, whisper-quiet `#585858` bottom-right telemetry, instant SQLite FTS5 startup, and clean in-memory buffer wipe on exit (`Ctrl+Q`).

---

## Architecture

| File | Responsibility |
| :--- | :--- |
| `main.py` | Self-healing `.venv` bootstrap, frameless Wayland/X11 window management (`startSystemMove` / `startSystemResize`), zero-chrome split canvas, inline Compose / Find & Replace / Folder / Account / Shortcut views, and instant memory wipe. |
| `theme.py` | `PALETTE_DARK` (`#141414`) & `PALETTE_LIGHT` (`#f2f2f0`), installed font probing (`JetBrains Mono` / `Roboto` stacks), `8pt`–`48pt` dynamic typography scaling, `2px` solid caret (`1000ms` blink), and borderless QSS generator. |
| `database.py` | Local SQLite WAL cache (`~/.local/share/vibemail/cache.db`) with FTS5 full-text search virtual table, folder counters, draft storage, and `secure_wipe_bytearray`. |
| `mail_client.py` | Off-main-thread `QThread` IMAP4_SSL & SMTP_SSL/STARTTLS worker, RFC 822 MIME parser, HTML-to-plain sanitizer, and KDE KWallet / SecretService `keyring` password handling. |
| `requirements.txt` | Minimal runtime dependencies (`PyQt6`, `keyring`, `html2text`). |
| `vibemail.desktop` | KDE Plasma XDG desktop launcher with `StartupWMClass=VibeMail`. |
| `icon.svg` | Flat matte charcoal vector application icon. |

---

## Installation on Kubuntu / KDE Plasma

```bash
cd vibemail
python3 -m venv .venv
.venv/bin/pip install --upgrade pip
.venv/bin/pip install -r requirements.txt
```

Because `main.py` includes a **self-healing `.venv` bootstrap**, you can launch it directly without activating the virtual environment:

```bash
chmod +x main.py
python3 main.py
```

### Desktop Launcher (KDE Application Menu / KRunner)

Update `Exec=` and `Icon=` in `vibemail.desktop` to your absolute install directory, then install it to your local XDG applications directory:

```bash
APP_DIR="$(pwd)"
sed -e "s|python3 %k/../main.py|${APP_DIR}/.venv/bin/python ${APP_DIR}/main.py|" \
    -e "s|Icon=icon.svg|Icon=${APP_DIR}/icon.svg|" \
    vibemail.desktop > ~/.local/share/applications/vibemail.desktop
update-desktop-database ~/.local/share/applications/
```

---

## Keyboard Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `F1` | Open interactive keyboard-driven & mouse-assisted shortcuts menu |
| `j` / `k` or `Up` / `Down` | Move message selection |
| `c` | Compose new email inline |
| `r` / `f` | Reply / Forward active message |
| `Ctrl+Enter` | Send composed message via SMTP |
| `Ctrl+S` | Save active compose buffer to Drafts |
| `e` | Archive active message |
| `u` | Toggle read / unread |
| `s` | Toggle star / flag |
| `#` / `Delete` | Move to Trash (or permanently delete in Trash) |
| `g` / `Ctrl+G` / `1`–`5` | Switch folders (`INBOX`, `Sent`, `Drafts`, `Archive`, `Trash`) |
| `Ctrl+R` | Sync active folder with IMAP server |
| `Ctrl+,` | Open inline IMAP / SMTP & KDE KWallet account configuration |
| `Ctrl+F` / `Ctrl+H` | Inline bottom search & Find/Replace strip |
| `Ctrl+Shift+D` | Toggle Dark (`#141414`) / Light (`#f2f2f0`) palette |
| `Ctrl+M` | Toggle Monospace / Sans-Serif font family |
| `Ctrl+=` / `Ctrl+-` / `Ctrl+0` | Scale typography (`8pt`–`48pt`, default `13pt`) or `Ctrl+Wheel` |
| `Ctrl+I` | Cycle bottom-right telemetry detail (`compact` → `standard` → `verbose`) |
| `Ctrl+T` | Insert `[YYYY-MM-DD HH:MM] ` timestamp at caret |
| `Ctrl+Shift+L` | Insert `- [ ] ` checklist item at caret |
| `Ctrl+Shift+B` | Insert `• ` bullet point at caret |
| `Ctrl+Shift+C` | Copy active message / draft body to clipboard |
| `F11` / `Ctrl+Shift+F` | Toggle frameless window mode |
| `Alt + Left Drag` | Move window from anywhere on canvas (Wayland & X11 native) |
| `Escape` | Context-aware close (bar → view → exit at root) |
| `Ctrl+Q` | Wipe in-memory buffers and exit immediately |

---

## Gmail & Security

Press `Ctrl+Shift+G` (or `Ctrl+,`) to load the Gmail preset (`imap.gmail.com:993`, `smtp.gmail.com:465`, automatic `[Gmail]/*` folder mapping). Authenticate with a Google App Password or OAuth2 (`ya29.*`) access token — secrets are stored exclusively in **KDE KWallet** via `keyring` and zeroed in memory after every sync.

