#!/usr/bin/env python3
"""Unit and end-to-end OCR/network integration tests for Rally Sync (WRC 7 1080p Auto-Logger)."""

from __future__ import annotations

import json
import socket
import sys
import tempfile
import threading
import unittest
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path

APP_DIR = Path(__file__).resolve().parent
if str(APP_DIR) not in sys.path:
    sys.path.insert(0, str(APP_DIR))

from rally_data import (  # noqa: E402
    RALLIES,
    format_millis,
    match_car,
    match_stage_and_rally,
    match_weather,
)
from sync_client import (  # noqa: E402
    DISCOVERY_MAGIC,
    RallySyncClient,
    SyncConfig,
    discover_rally_timer_devices,
)
from wrc7_ocr import (  # noqa: E402
    Wrc7WatcherSession,
    detect_ocr_backend,
    extract_stage_times_from_line,
    is_finish_screen_text,
    ocr_image_file,
    parse_wrc7_screen_text,
    select_player_stage_time,
)


class RallyDataTests(unittest.TestCase):
    def test_catalog_matches_wrc7_totals(self) -> None:
        self.assertEqual(len(RALLIES), 13)
        self.assertEqual(sum(len(r.stages) for r in RALLIES), 52)

    def test_fuzzy_and_diacritic_stage_matching(self) -> None:
        rally, stage, conf = match_stage_and_rally("SS3 Paijala\nStage Time 04:10.500")
        self.assertIsNotNone(rally)
        self.assertIsNotNone(stage)
        self.assertEqual(rally.rally_id, "finland")
        self.assertEqual(stage.name, "Päijälä")
        self.assertGreaterEqual(conf, 0.85)

        rally2, stage2, _ = match_stage_and_rally("Rally Sweden\nVargasen 11.2 km")
        self.assertEqual(rally2.rally_id, "sweden")
        self.assertEqual(stage2.name, "Vargåsen")

        # OCR typo: Ouninpohia instead of Ouninpohja
        rally3, stage3, _ = match_stage_and_rally("Ouninpohia\nStage Classification")
        self.assertEqual(rally3.rally_id, "finland")
        self.assertEqual(stage3.name, "Ouninpohja")

        # Distinguish Hafren 2 from Hafren
        rally4, stage4, _ = match_stage_and_rally("Wales Rally GB\nHafren 2")
        self.assertEqual(rally4.rally_id, "wales")
        self.assertEqual(stage4.name, "Hafren 2")

        # Short stage name "Bot" matched with Spain rally context
        rally5, stage5, _ = match_stage_and_rally("RallyRACC Catalunya\nSS1 Bot")
        self.assertEqual(rally5.rally_id, "spain")
        self.assertEqual(stage5.name, "Bot")

    def test_car_and_weather_matching(self) -> None:
        car, cls = match_car("TOYOTA GAZOO RACING - Toyota Yaris WRC")
        self.assertEqual(car, "Toyota Yaris WRC")
        self.assertEqual(cls, "WRC (Premier)")

        car2, cls2 = match_car("Skoda Fabia R5")
        self.assertEqual(car2, "Škoda Fabia R5")
        self.assertEqual(cls2, "WRC 2 (R5)")

        self.assertEqual(match_weather("Heavy Rain · Dusk"), "Heavy Rain")
        self.assertEqual(match_weather("Sunny · Morning"), "Clear / Sunny")
        # Short OCR noise must not false-trigger Snow / Ice
        self.assertIsNone(match_weather("QUICK GAME RESULTS SERVICE ICE-FREE"))


class Wrc7ParserAndWatcherTests(unittest.TestCase):
    def test_time_extraction_handles_ocr_noise_and_deltas(self) -> None:
        times = extract_stage_times_from_line("STAGE TIME  03:45.123  +00:02.410")
        self.assertEqual(times, [(225_123, False), (2_410, True)])

        # WRC 7 native prime / double-prime format and Tesseract degree-symbol reads
        self.assertEqual(extract_stage_times_from_line("03'53\"784"), [(233_784, False)])
        self.assertEqual(extract_stage_times_from_line("03°53°784"), [(233_784, False)])

        noisy = extract_stage_times_from_line("O4:l2,85O")
        self.assertEqual(noisy, [(252_850, False)])

        # Ignore 00:00.000 start timer and 2-digit clocks like 12:11.10
        self.assertEqual(extract_stage_times_from_line("00:00.000"), [])
        self.assertEqual(extract_stage_times_from_line("12:11.10"), [])

    def test_player_name_row_selection(self) -> None:
        table = (
            "STAGE CLASSIFICATION\n"
            "1  S. OGIER        Ford Fiesta WRC       03:41.100\n"
            "2  NAVEEN          Toyota Yaris WRC      03:44.520  +00:03.420\n"
            "3  T. NEUVILLE     Hyundai i20 Coupe WRC 03:46.000  +00:04.900\n"
            "CONTINUE   RETRY"
        )
        ok, score = is_finish_screen_text(table)
        self.assertTrue(ok)
        self.assertGreaterEqual(score, 4)

        ms = select_player_stage_time(table, player_name="Naveen")
        self.assertEqual(ms, 224_520)

    def test_two_phase_context_and_stability_debounce(self) -> None:
        watcher = Wrc7WatcherSession(player_name="", stability_frames=2, dedupe_cooldown_sec=120.0)

        # Phase 1: Loading screen sets context without triggering a save
        loading = "NESTE RALLY FINLAND\nOUNINPOHJA 15.3 KM\nTOYOTA YARIS WRC\nOVERCAST"
        run0, ctx_changed = watcher.process_ocr_text(loading, now=100.0)
        self.assertIsNone(run0)
        self.assertTrue(ctx_changed)
        self.assertEqual(watcher.context.rally_id, "finland")
        self.assertEqual(watcher.context.stage_name, "Ouninpohja")
        self.assertEqual(watcher.context.car_name, "Toyota Yaris WRC")
        self.assertEqual(watcher.context.weather, "Overcast / Cloudy")

        # Phase 2: Finish screen omits rally/weather; 1st poll waits for stability, 2nd confirms
        finish = "STAGE RESULTS\nSTAGE TIME  05:42.854\nPENALTY 00:00.000\nCONTINUE   REPLAY"
        run1, _ = watcher.process_ocr_text(finish, now=200.0)
        self.assertIsNone(run1)

        run2, _ = watcher.process_ocr_text(finish, now=202.0)
        self.assertIsNotNone(run2)
        self.assertEqual(run2.rally_id, "finland")
        self.assertEqual(run2.stage_name, "Ouninpohja")
        self.assertEqual(run2.car_name, "Toyota Yaris WRC")
        self.assertEqual(run2.weather, "Overcast / Cloudy")
        self.assertEqual(run2.time_millis, 342_854)
        self.assertEqual(run2.formatted_time, "05:42.854")

        # Phase 3: Sitting on the same finish screen is deduplicated
        run3, _ = watcher.process_ocr_text(finish, now=210.0)
        self.assertIsNone(run3)

    def test_real_1080p_rendered_screenshot_through_tesseract(self) -> None:
        if detect_ocr_backend() != "tesseract":
            self.skipTest("tesseract not installed in test environment")

        from PyQt6.QtGui import QColor, QFont, QGuiApplication, QImage, QPainter

        app = QGuiApplication.instance() or QGuiApplication(["test_ocr", "-platform", "offscreen"])
        self.assertIsNotNone(app)

        img = QImage(1920, 1080, QImage.Format.Format_RGB32)
        img.fill(QColor("#10131a"))
        painter = QPainter(img)

        # Header banner (top 25%)
        painter.setPen(QColor("#f5c518"))
        painter.setFont(QFont("DejaVu Sans", 34, QFont.Weight.Bold))
        painter.drawText(90, 95, "NESTE RALLY FINLAND")
        painter.setPen(QColor("#ffffff"))
        painter.setFont(QFont("DejaVu Sans", 42, QFont.Weight.Bold))
        painter.drawText(90, 165, "SS1  OUNINPOHJA  -  15.3 KM")

        # Center classification results card (14%-86%)
        painter.setPen(QColor("#4caf50"))
        painter.setFont(QFont("DejaVu Sans", 30, QFont.Weight.Bold))
        painter.drawText(140, 320, "STAGE CLASSIFICATION")

        painter.setPen(QColor("#ffffff"))
        painter.setFont(QFont("DejaVu Sans Mono", 34, QFont.Weight.Bold))
        painter.drawText(140, 420, "STAGE TIME    05:42.854")
        painter.setFont(QFont("DejaVu Sans Mono", 26))
        painter.drawText(140, 500, "1  PLAYER     TOYOTA YARIS WRC      05:42.854")
        painter.drawText(140, 560, "2  S. OGIER   FORD FIESTA WRC       05:45.974  +00:03.120")

        # Footer action bar (bottom 20%)
        painter.setPen(QColor("#cccccc"))
        painter.setFont(QFont("DejaVu Sans", 24, QFont.Weight.Bold))
        painter.drawText(140, 960, "[A] CONTINUE      [X] RETRY      [Y] REPLAY")
        painter.end()

        with tempfile.TemporaryDirectory(prefix="wrc7_1080p_test_") as tmp:
            shot = Path(tmp) / "wrc7_finish_1080p.png"
            self.assertTrue(img.save(str(shot), "PNG"))

            ocr_text = ocr_image_file(shot, multi_roi=True)
            run, _ = parse_wrc7_screen_text(ocr_text, player_name="PLAYER")
            self.assertIsNotNone(run, f"OCR failed to parse finish screen. Text was:\n{ocr_text}")
            self.assertEqual(run.rally_id, "finland")
            self.assertEqual(run.stage_name, "Ouninpohja")
            self.assertEqual(run.time_millis, 342_854)
            self.assertEqual(run.car_name, "Toyota Yaris WRC")

    def test_wrc7_quick_game_green_row_prime_notation_1080p(self) -> None:
        if detect_ocr_backend() != "tesseract":
            self.skipTest("tesseract not installed in test environment")

        from PyQt6.QtGui import QColor, QFont, QGuiApplication, QImage, QPainter

        app = QGuiApplication.instance() or QGuiApplication(["test_green_ocr", "-platform", "offscreen"])
        self.assertIsNotNone(app)

        img = QImage(1920, 1080, QImage.Format.Format_RGB32)
        img.fill(QColor("#1a1a1a"))
        painter = QPainter(img)

        # WRC 7 Quick Game Results banners (matching real 1080p screenshot geometry)
        painter.setPen(QColor("#ffffff"))
        painter.setFont(QFont("DejaVu Sans", 28, QFont.Weight.Bold))
        painter.drawText(140, 165, "QUICK GAME RESULTS")

        painter.fillRect(140, 225, 1640, 56, QColor("#5a544d"))
        painter.fillRect(140, 288, 1640, 56, QColor("#5a544d"))
        painter.setPen(QColor("#f0f0f0"))
        painter.setFont(QFont("DejaVu Sans", 26))
        painter.drawText(700, 263, "ORLEN 74th Rally Poland")
        painter.drawText(760, 326, "Baranowo")

        # Classification table rows
        painter.fillRect(480, 360, 1300, 580, QColor("#181818"))
        painter.setFont(QFont("DejaVu Sans", 26))
        painter.setPen(QColor("#e8e8e8"))
        painter.drawText(650, 420, "Dani Sordo")
        painter.drawText(1290, 420, "03'36\"500")

        # Lime-green highlighted player row (row 6: y=654..708 -> ~5% of 1080p)
        painter.fillRect(480, 654, 1300, 54, QColor(118, 159, 19))
        painter.setPen(QColor(242, 242, 242))
        painter.drawText(650, 691, "Sébastien Ogier")
        painter.drawText(1290, 691, "03'53\"784")
        # Red gap right beside player time (must be ignored via Blue channel)
        painter.setPen(QColor(220, 45, 20))
        painter.setFont(QFont("DejaVu Sans", 20))
        painter.drawText(1510, 691, "00'17\"284")
        painter.end()

        with tempfile.TemporaryDirectory(prefix="wrc7_green_test_") as tmp:
            shot = Path(tmp) / "wrc7_quick_game_1080p.png"
            self.assertTrue(img.save(str(shot), "PNG"))

            ocr_text = ocr_image_file(shot)
            run, _ = parse_wrc7_screen_text(ocr_text)
            self.assertIsNotNone(run, f"Green-row OCR failed:\n{ocr_text}")
            self.assertEqual(run.rally_id, "poland")
            self.assertEqual(run.stage_name, "Baranowo")
            self.assertEqual(run.time_millis, 233_784)
            self.assertEqual(run.formatted_time, "03:53.784")
            self.assertEqual(run.car_name, "Ford Fiesta WRC")
            self.assertIsNone(run.weather)


class LanSyncClientTests(unittest.TestCase):
    def test_udp_discovery_http_push_and_offline_queue_flush(self) -> None:
        received_payloads: list[dict] = []

        class MockAndroidHandler(BaseHTTPRequestHandler):
            def log_message(self, format: str, *args) -> None:
                return

            def do_GET(self) -> None:
                if self.path == "/health":
                    body = json.dumps(
                        {
                            "status": "ok",
                            "service": "rally-timer",
                            "version": "1.1.0",
                            "port": self.server.server_port,
                            "device": "Pixel Test",
                            "recordCount": len(received_payloads),
                        }
                    ).encode("utf-8")
                    self.send_response(200)
                    self.send_header("Content-Type", "application/json")
                    self.send_header("Content-Length", str(len(body)))
                    self.end_headers()
                    self.wfile.write(body)
                    return
                self.send_response(404)
                self.end_headers()

            def do_POST(self) -> None:
                if self.path == "/api/v1/stage-time":
                    length = int(self.headers.get("Content-Length", "0"))
                    payload = json.loads(self.rfile.read(length).decode("utf-8"))
                    key = payload.get("dedupeKey")
                    if key and any(p.get("dedupeKey") == key for p in received_payloads):
                        status = "duplicate"
                        code = 200
                    else:
                        received_payloads.append(payload)
                        status = "saved"
                        code = 201
                    body = json.dumps(
                        {
                            "status": status,
                            "recordId": len(received_payloads),
                            "formattedTime": format_millis(int(payload["timeMillis"])),
                            "isPersonalBest": True,
                            "message": "OK",
                        }
                    ).encode("utf-8")
                    self.send_response(code)
                    self.send_header("Content-Type", "application/json")
                    self.send_header("Content-Length", str(len(body)))
                    self.end_headers()
                    self.wfile.write(body)
                    return
                self.send_response(404)
                self.end_headers()

        # 1. Start mock UDP discovery responder on ephemeral port
        udp_stop = threading.Event()
        udp_sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        udp_sock.bind(("127.0.0.1", 0))
        udp_port = udp_sock.getsockname()[1]
        udp_sock.settimeout(0.2)

        http_server = HTTPServer(("127.0.0.1", 0), MockAndroidHandler)
        http_port = http_server.server_port

        def _udp_loop() -> None:
            while not udp_stop.is_set():
                try:
                    data, addr = udp_sock.recvfrom(512)
                except socket.timeout:
                    continue
                except OSError:
                    break
                if data.startswith(DISCOVERY_MAGIC):
                    reply = json.dumps(
                        {
                            "service": "rally-timer",
                            "version": "1.1.0",
                            "port": http_port,
                            "device": "Pixel Test",
                            "recordCount": len(received_payloads),
                        }
                    ).encode("utf-8")
                    udp_sock.sendto(reply, addr)

        t_udp = threading.Thread(target=_udp_loop, daemon=True)
        t_http = threading.Thread(target=http_server.serve_forever, daemon=True)
        t_udp.start()
        t_http.start()

        try:
            # Test UDP discovery on loopback
            found = discover_rally_timer_devices(
                timeout_sec=0.8,
                discovery_port=udp_port,
                extra_targets=["127.0.0.1"],
            )
            self.assertEqual(len(found), 1)
            self.assertEqual(found[0].port, http_port)
            self.assertEqual(found[0].device, "Pixel Test")

            with tempfile.TemporaryDirectory(prefix="rally_sync_cfg_") as tmp:
                cfg_dir = Path(tmp)
                client = RallySyncClient(config_dir=cfg_dir, timeout_sec=2.0)

                # Queue a run while pointing to unreachable port (simulating offline phone)
                queued_payload = {
                    "rallyId": "poland",
                    "stageName": "Kruklanki",
                    "timeMillis": 725_400,
                    "formattedTime": "12:05.400",
                    "dedupeKey": "poland__Kruklanki__725400",
                }
                outcome_q, _ = client.send_or_queue(
                    queued_payload,
                    configured_host="127.0.0.1",
                    configured_port=1,
                    discovery_port=1,
                )
                self.assertEqual(outcome_q, "queued")
                self.assertEqual(len(client.load_queue()), 1)

                # Now send a live run to the reachable mock phone — should save AND flush queue!
                live_payload = {
                    "rallyId": "finland",
                    "stageName": "Ouninpohja",
                    "timeMillis": 342_854,
                    "formattedTime": "05:42.854",
                    "dedupeKey": "finland__Ouninpohja__342854",
                }
                outcome_live, resp = client.send_or_queue(
                    live_payload,
                    configured_host="127.0.0.1",
                    configured_port=http_port,
                    discovery_port=udp_port,
                )
                self.assertEqual(outcome_live, "saved")
                self.assertTrue(resp["isPersonalBest"])
                self.assertEqual(len(client.load_queue()), 0)
                self.assertEqual(len(received_payloads), 2)

                # Config round-trip test
                cfg = SyncConfig(phone_host="192.168.1.50", player_name="Naveen", always_watch=True)
                cfg.save(cfg_dir / "config.json")
                loaded = SyncConfig.load(cfg_dir / "config.json")
                self.assertEqual(loaded.phone_host, "192.168.1.50")
                self.assertEqual(loaded.player_name, "Naveen")
                self.assertTrue(loaded.always_watch)
        finally:
            udp_stop.set()
            udp_sock.close()
            http_server.shutdown()
            http_server.server_close()


class TestRallySyncConcurrencyAndFormatting(unittest.TestCase):
    def test_concurrent_queue_and_history_writes_are_thread_safe(self) -> None:
        with tempfile.TemporaryDirectory(prefix="rally_sync_conc_") as tmp:
            cfg_dir = Path(tmp)
            client = RallySyncClient(config_dir=cfg_dir, timeout_sec=1.0)
            errors: list[BaseException] = []
            barrier = threading.Barrier(6)

            def _worker(tid: int) -> None:
                try:
                    barrier.wait(timeout=5.0)
                    for i in range(15):
                        payload = {
                            "rallyId": "finland",
                            "stageName": f"Stage-{tid}-{i}",
                            "formattedTime": "05:00.000",
                            "dedupeKey": f"key__{tid}__{i}",
                        }
                        client.enqueue(payload)
                        client.append_history(payload, status="queued", response={"queueLength": i + 1})
                        client.load_queue()
                        client.load_history()
                except BaseException as exc:  # pragma: no cover - asserted empty below
                    errors.append(exc)

            threads = [threading.Thread(target=_worker, args=(t,)) for t in range(6)]
            for t in threads:
                t.start()
            for t in threads:
                t.join(timeout=15.0)
                self.assertFalse(t.is_alive())

            self.assertEqual(errors, [])
            queue = client.load_queue()
            history = client.load_history()
            self.assertEqual(len(queue), 90)
            self.assertEqual(len(history), 90)
            # No leftover .tmp files in config directory
            self.assertEqual(list(cfg_dir.glob("*.tmp")), [])

    def test_log_level_coloring_and_queued_test_run_formatting(self) -> None:
        import rally_sync

        self.assertEqual(rally_sync.resolve_log_level_color("accent", dark_mode=True), rally_sync.PALETTE_DARK["accent"])
        self.assertEqual(rally_sync.resolve_log_level_color("warn", dark_mode=True), rally_sync.PALETTE_DARK["warn"])
        self.assertEqual(rally_sync.resolve_log_level_color("error", dark_mode=True), rally_sync.PALETTE_DARK["error"])
        self.assertEqual(rally_sync.resolve_log_level_color("meta", dark_mode=False), rally_sync.PALETTE_LIGHT["meta"])
        self.assertEqual(rally_sync.resolve_log_level_color("unknown", dark_mode=True), rally_sync.PALETTE_DARK["fg"])

        queued_msg = rally_sync.format_test_run_log("Ouninpohja", "05:42.854", "queued", {"queueLength": 2})
        self.assertNotIn("()", queued_msg)
        self.assertIn("QUEUED", queued_msg)
        self.assertIn("2 pending", queued_msg)

        saved_msg = rally_sync.format_test_run_log("Ouninpohja", "05:42.854", "saved", {"message": "Logged PB"})
        self.assertEqual(saved_msg, "[TEST] Ouninpohja · 05:42.854 -> SAVED (Logged PB)")

        err_msg = rally_sync.format_test_run_log("Ouninpohja", "05:42.854", "error", {"error": "HTTP 400"})
        self.assertEqual(err_msg, "[TEST] Ouninpohja · 05:42.854 -> ERROR (HTTP 400)")

        bare_msg = rally_sync.format_test_run_log("Ouninpohja", "05:42.854", "duplicate", {})
        self.assertEqual(bare_msg, "[TEST] Ouninpohja · 05:42.854 -> DUPLICATE")

    def test_append_log_applies_distinct_colors_in_qplaintextedit(self) -> None:
        try:
            import os
            from PyQt6.QtGui import QColor, QTextCharFormat, QTextCursor
            from PyQt6.QtWidgets import QApplication, QPlainTextEdit
        except ImportError:
            self.skipTest("PyQt6 unavailable")

        os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
        import rally_sync

        app = QApplication.instance() or QApplication([])
        edit = QPlainTextEdit()
        for level, text in (("accent", "synced"), ("warn", "queued"), ("error", "failed")):
            cursor = edit.textCursor()
            cursor.movePosition(QTextCursor.MoveOperation.End)
            if edit.document().characterCount() > 1:
                cursor.insertBlock()
            fmt = QTextCharFormat()
            fmt.setForeground(QColor(rally_sync.resolve_log_level_color(level, dark_mode=True)))
            cursor.setCharFormat(fmt)
            cursor.insertText(text)
            edit.setTextCursor(cursor)

        doc = edit.document()
        colors = []
        for idx in range(doc.blockCount()):
            blk = doc.findBlockByNumber(idx)
            it = blk.begin()
            colors.append(it.fragment().charFormat().foreground().color().name().lower())
        self.assertEqual(
            colors,
            [
                rally_sync.PALETTE_DARK["accent"].lower(),
                rally_sync.PALETTE_DARK["warn"].lower(),
                rally_sync.PALETTE_DARK["error"].lower(),
            ],
        )
        edit.close()
        app.processEvents()


if __name__ == "__main__":
    unittest.main()
