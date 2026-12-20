#!/usr/bin/env python3
"""
VibeWatch JSON Exporter (`export_data.py`)

Exports all tracked activity events from `~/.local/share/vibewatch/activity.db`
along with `~/.config/vibewatch/categories.json` rules into a single portable
JSON file (defaulting to `~/Desktop/vibewatch-export-YYYY-MM-DD.json`).

Usage:
  python3 export_data.py
  python3 export_data.py --output ~/Desktop/my-export.json
"""

from __future__ import annotations

import argparse
import json
from datetime import datetime
from pathlib import Path

from vibewatch_core import DEFAULT_CATEGORIES_PATH, DEFAULT_DB_PATH, export_activity_json


def default_export_path() -> Path:
    stamp = datetime.now().strftime("%Y-%m-%d")
    return Path.home() / "Desktop" / f"vibewatch-export-{stamp}.json"


def main() -> None:
    parser = argparse.ArgumentParser(description="Export VibeWatch activity data and categories to JSON.")
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        default=default_export_path(),
        help="Destination JSON file path (default: ~/Desktop/vibewatch-export-YYYY-MM-DD.json).",
    )
    parser.add_argument("--db", type=Path, default=DEFAULT_DB_PATH, help="Source SQLite database path.")
    parser.add_argument(
        "--categories",
        type=Path,
        default=DEFAULT_CATEGORIES_PATH,
        help="Source categories.json path.",
    )
    args = parser.parse_args()

    summary = export_activity_json(
        output_path=args.output,
        db_path=args.db,
        categories_path=args.categories,
    )
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
