#!/usr/bin/env bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -x "$DIR/.venv/bin/python3" ]]; then
    exec "$DIR/.venv/bin/python3" "$DIR/yt_downloader.py" "$@"
elif [[ -x "$DIR/.venv/bin/python" ]]; then
    exec "$DIR/.venv/bin/python" "$DIR/yt_downloader.py" "$@"
fi
exec /usr/bin/env python3 "$DIR/yt_downloader.py" "$@"
