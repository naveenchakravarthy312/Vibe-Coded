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
        fx_entry = next(e for e in cat["apps"] if e["id"] == "fx-991de-x")
        self.assertEqual([x["id"] for x in matrices["android"]], ["fx-991de-x"])
        self.assertEqual(matrices["android"][0]["version"], rel.bump_semver(fx_entry["version"], "patch"))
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

            # Auto Clicker uses Tkinter + evdev (never PyQt6)
            ac_deb = rel.build_linux_deb(by_id["autoclicker-linux"], out_dir)
            ac_info = subprocess.run(
                ["dpkg-deb", "-I", str(ac_deb)],
                capture_output=True,
                text=True,
                check=True,
            ).stdout
            self.assertIn("python3-tk", ac_info)
            self.assertIn("python3-evdev", ac_info)
            self.assertNotIn("python3-pyqt6", ac_info)

            # Scratchpad .deb rewrites scratchpad-editor to target /opt/vibestore/vibe-notepad/ephemeral_pad.py
            np_deb = rel.build_linux_deb(by_id["notepad-linux"], out_dir)
            np_stage = out_dir / "np_extracted"
            subprocess.run(["dpkg-deb", "-x", str(np_deb), str(np_stage)], check=True)
            ed_text = (np_stage / "usr/bin/scratchpad-editor").read_text(encoding="utf-8")
            self.assertIn('APP="/opt/vibestore/vibe-notepad/ephemeral_pad.py"', ed_text)
            self.assertIn('PY_BIN="/usr/bin/python3"', ed_text)
            self.assertTrue((np_stage / "opt/vibestore/vibe-notepad/fonts/jetbrains_mono_regular.ttf").is_file())
            self.assertIn("MimeType=text/plain;text/markdown;", (np_stage / "usr/share/applications/vibe-notepad.desktop").read_text(encoding="utf-8"))

            # VibeWatch systemd unit keeps Nice=10 and MemoryMax=128M
            vw_deb = rel.build_linux_deb(by_id["vibewatch-linux"], out_dir)
            vw_stage = out_dir / "vw_extracted"
            subprocess.run(["dpkg-deb", "-x", str(vw_deb), str(vw_stage)], check=True)
            vw_unit = (vw_stage / "usr/lib/systemd/user/vibewatch.service").read_text(encoding="utf-8")
            self.assertIn("Nice=10", vw_unit)
            self.assertIn("MemoryMax=128M", vw_unit)

            zip_path = rel.build_macos_zip(by_id["notepad-macos"], out_dir)
            self.assertTrue(zip_path.is_file())
            with zipfile.ZipFile(zip_path, "r") as zf:
                names = set(zf.namelist())
            self.assertIn("Scratchpad.app/Contents/Info.plist", names)
            self.assertIn("Scratchpad.app/Contents/MacOS/Scratchpad", names)
            self.assertIn("Scratchpad.app/Contents/Resources/ephemeral_pad.py", names)


if __name__ == "__main__":
    unittest.main()
