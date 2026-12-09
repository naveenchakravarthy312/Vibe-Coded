#!/usr/bin/env python3
"""Unit and packaging verification tests for scripts/release.py and catalog.json."""

from __future__ import annotations

import json
import subprocess
import sys
import tempfile
import unittest
import zipfile
from pathlib import Path

SCRIPTS_DIR = Path(__file__).resolve().parent
if str(SCRIPTS_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPTS_DIR))

import release as rel  # noqa: E402


class ReleaseAutomationTests(unittest.TestCase):
    def test_catalog_schema_and_all_recipes_present(self) -> None:
        cat = rel.load_catalog()
        errors = rel.validate_catalog(cat, require_hashes=False)
        self.assertEqual(errors, [])
        self.assertGreaterEqual(len(cat["apps"]), 24)
        for entry in cat["apps"]:
            if entry["platform"] in ("linux", "macos", "windows"):
                self.assertIn(entry["id"], rel.RECIPES)

    def test_bump_semver(self) -> None:
        self.assertEqual(rel.bump_semver("1.0", "minor"), "1.1.0")
        self.assertEqual(rel.bump_semver("1.2.3", "patch"), "1.2.4")
        self.assertEqual(rel.bump_semver("v1.2.3", "major"), "2.0.0")

    def test_ci_matrices_mapping(self) -> None:
        cat = rel.load_catalog()
        matrices = rel.build_ci_matrices(
            cat,
            changed_paths=[
                "Android/fx-991de-x/app/src/main/MainActivity.kt",
                "Cross-Platform/VibeStore/vibestore.py",
                "Extensions/tigerjython-companion/src/extension.ts",
                "Android/Modded/mergecar_modded.apk",
            ],
            bump="patch",
        )
        self.assertEqual([x["id"] for x in matrices["android"]], ["fx-991de-x"])
        self.assertEqual(matrices["android"][0]["version"], "1.0.1")
        self.assertEqual([x["id"] for x in matrices["linux"]], ["vibestore-linux"])
        self.assertEqual([x["id"] for x in matrices["macos"]], ["vibestore-macos"])
        self.assertEqual([x["id"] for x in matrices["windows"]], ["vibestore-windows"])
        self.assertEqual([x["id"] for x in matrices["vscode"]], ["tigerjython-companion"])

    def test_linux_deb_and_macos_zip_build_into_temp(self) -> None:
        cat = rel.load_catalog()
        by_id = {e["id"]: dict(e) for e in cat["apps"]}
        with tempfile.TemporaryDirectory() as tmp:
            out_dir = Path(tmp)
            deb_path = rel.build_linux_deb(by_id["vibestore-linux"], out_dir)
            self.assertTrue(deb_path.is_file())
            dpkg_info = subprocess.run(
                ["dpkg-deb", "-I", str(deb_path)],
                capture_output=True,
                text=True,
                check=True,
            )
            self.assertIn("Package: vibe-store", dpkg_info.stdout)
            dpkg_contents = subprocess.run(
                ["dpkg-deb", "-c", str(deb_path)],
                capture_output=True,
                text=True,
                check=True,
            )
            self.assertIn("/usr/bin/vibestore", dpkg_contents.stdout)
            self.assertIn("/usr/share/applications/vibe-store.desktop", dpkg_contents.stdout)

            zip_path = rel.build_macos_zip(by_id["notepad-macos"], out_dir)
            self.assertTrue(zip_path.is_file())
            with zipfile.ZipFile(zip_path, "r") as zf:
                names = set(zf.namelist())
            self.assertIn("Scratchpad.app/Contents/Info.plist", names)
            self.assertIn("Scratchpad.app/Contents/MacOS/Scratchpad", names)
            self.assertIn("Scratchpad.app/Contents/Resources/ephemeral_pad.py", names)


if __name__ == "__main__":
    unittest.main()
