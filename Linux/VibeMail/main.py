#!/usr/bin/env python3
"""VibeMail — Zero-Chrome Linux Desktop Email Client (PyQt6 / Kubuntu & KDE Plasma).

Features:
- Self-healing .venv bootstrap (auto re-execs into local .venv if present)
- Pure flat charcoal canvas (#141414 dark / #f2f2f0 light) with zero chrome
- Strict 24px viewport margins and 24px whitespace gutter between panes
- Sandboxed HTML reader with offline cid: inline images & opt-in remote pictures
- Native Wayland & X11 frameless toggle (F11 / Ctrl+Shift+F), Alt+Drag canvas move,
  24px margin drag move, and 8px perimeter edge resize via QWindow.startSystemMove/Resize
- Full keyboard-first navigation, inline Find & Replace, inline Compose/Reply/Forward,
  inline IMAP/SMTP configuration (KDE KWallet), and instant in-memory wipe on Ctrl+Q
"""

from __future__ import annotations

import ipaddress
import os
import re
import socket
import sys
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Dict, List, Optional, Set, Union


def _bootstrap_venv() -> None:
    """Self-healing environment: re-exec inside local .venv if launched outside it."""
    if os.environ.get("VIBEMAIL_BOOTSTRAPPED") == "1":
        return
    project_root = Path(__file__).resolve().parent
    venv_dir = project_root / ".venv"
    venv_python = venv_dir / "bin" / "python"
    if venv_python.exists() and Path(sys.prefix).resolve() != venv_dir.resolve():
        os.environ["VIBEMAIL_BOOTSTRAPPED"] = "1"
        os.execv(str(venv_python), [str(venv_python), *sys.argv])


_bootstrap_venv()

from PyQt6.QtCore import (
    QByteArray,
    QEvent,
    QMimeData,
    QPoint,
    QRect,
    QSize,
    Qt,
    QTimer,
    QUrl,
    pyqtSignal,
)
from PyQt6.QtGui import (
    QColor,
    QCursor,
    QDragEnterEvent,
    QDropEvent,
    QFont,
    QFontMetrics,
    QIcon,
    QKeyEvent,
    QKeySequence,
    QMouseEvent,
    QPainter,
    QShortcut,
    QTextCharFormat,
    QTextCursor,
    QTextDocument,
    QWheelEvent,
)
from PyQt6.QtWidgets import (
    QApplication,
    QCheckBox,
    QFileDialog,
    QFrame,
    QHBoxLayout,
    QLabel,
    QLineEdit,
    QListWidget,
    QListWidgetItem,
    QMainWindow,
    QPlainTextEdit,
    QStackedWidget,
    QStyle,
    QStyledItemDelegate,
    QStyleOptionViewItem,
    QTextBrowser,
    QTextEdit,
    QVBoxLayout,
    QWidget,
)

from database import AccountConfig, DEFAULT_FOLDERS, MailDatabase, MailMessage
from mail_client import MailClientController, store_password
from theme import (
    CARET_WIDTH_PX,
    EDGE_RESIZE_MARGIN_PX,
    PANE_GUTTER_PX,
    VIEWPORT_MARGIN_PX,
    ThemeManager,
)

MAX_REMOTE_IMAGE_BYTES = 10 * 1024 * 1024
REMOTE_IMAGE_TIMEOUT_SEC = 8

_DANGEROUS_BLOCK_RE = re.compile(
    r"(?is)<(script|iframe|object|embed|applet|noscript|style)\b[^>]*>.*?</\1>"
)
_DANGEROUS_VOID_RE = re.compile(r"(?is)<(?:meta|link|base|embed|object|iframe)\b[^>]*?/?>")
_EVENT_HANDLER_RE = re.compile(
    r"""(?is)\s+on[a-z]+\s*=\s*(?:"[^"]*"|'[^']*'|[^\s>]+)"""
)
_UNSAFE_URI_RE = re.compile(
    r"""(?is)\b(href|src)\s*=\s*(["'])\s*(?:javascript|vbscript):[^"']*\2"""
)
_LEGACY_COLOR_ATTR_RE = re.compile(
    r"""(?is)\s+(?:bgcolor|text)\s*=\s*(?:"[^"]*"|'[^']*'|[^\s>]+)"""
)
_STYLE_ATTR_RE = re.compile(r"""(?is)\bstyle\s*=\s*(["'])(.*?)\1""")
_INLINE_COLOR_PROP_RE = re.compile(
    r"(?i)(?:^|;)\s*(?:background(?:-color)?|color)\s*:[^;]*"
)
_BODY_INNER_RE = re.compile(r"(?is)<body\b[^>]*>(.*?)</body>")
_HEAD_BLOCK_RE = re.compile(r"(?is)<head\b[^>]*>.*?</head>")
_OUTER_SHELL_RE = re.compile(r"(?is)<!doctype[^>]*>|</?(?:html|body)\b[^>]*>")


def _strip_conflicting_inline_colors(match: re.Match[str]) -> str:
    quote = match.group(1)
    cleaned = _INLINE_COLOR_PROP_RE.sub("", match.group(2)).strip(" ;")
    if not cleaned:
        return ""
    return f"style={quote}{cleaned}{quote}"


def sanitize_email_html(raw_html: str) -> str:
    """Strip active content and conflicting light/dark color overrides from untrusted email HTML."""
    body_match = _BODY_INNER_RE.search(raw_html)
    fragment = body_match.group(1) if body_match else _HEAD_BLOCK_RE.sub("", raw_html)
    fragment = _OUTER_SHELL_RE.sub("", fragment)
    fragment = _DANGEROUS_BLOCK_RE.sub("", fragment)
    fragment = _DANGEROUS_VOID_RE.sub("", fragment)
    fragment = _EVENT_HANDLER_RE.sub("", fragment)
    fragment = _UNSAFE_URI_RE.sub(r'\1=\2#\2', fragment)
    fragment = _LEGACY_COLOR_ATTR_RE.sub("", fragment)
    fragment = _STYLE_ATTR_RE.sub(_strip_conflicting_inline_colors, fragment)
    return fragment.strip()


def wrap_themed_html(
    raw_html: str,
    palette: Dict[str, str],
    font_family: str,
    mono_family: str,
    font_pt: int,
) -> str:
    """Wrap sanitized email HTML in a zero-chrome dark/light stylesheet matching ThemeManager."""
    cleaned = sanitize_email_html(raw_html)
    fam = font_family.replace('"', "")
    mono = mono_family.replace('"', "")
    css = (
        f"html, body {{ background-color: {palette['canvas']}; color: {palette['fg']}; "
        f"font-family: \"{fam}\"; font-size: {font_pt}pt; line-height: 1.5; margin: 0; padding: 0; }}\n"
        f"p, div, span, li, td, th, section, article, main, header, footer {{ "
        f"background-color: {palette['canvas']}; color: {palette['fg']}; }}\n"
        f"h1, h2, h3, h4, h5, h6 {{ color: {palette['active']}; }}\n"
        f"a {{ color: {palette['active']}; text-decoration: underline; }}\n"
        f"img {{ max-width: 100%; height: auto; }}\n"
        f"blockquote {{ margin: 8px 0 8px 12px; padding-left: 10px; color: {palette['meta']}; }}\n"
        f"pre, code {{ font-family: \"{mono}\"; background-color: {palette['match_bg']}; color: {palette['fg']}; }}\n"
        f"hr {{ border: 0; height: 1px; background-color: {palette['match_bg']}; }}\n"
        f"table {{ border-collapse: collapse; max-width: 100%; }}\n"
    )
    return (
        '<!DOCTYPE html><html><head><meta charset="utf-8">'
        f"<style>{css}</style></head><body>{cleaned}</body></html>"
    )


def _is_disallowed_ip(ip_obj: Union[ipaddress.IPv4Address, ipaddress.IPv6Address]) -> bool:
    return (
        ip_obj.is_private
        or ip_obj.is_loopback
        or ip_obj.is_link_local
        or ip_obj.is_multicast
        or ip_obj.is_reserved
        or ip_obj.is_unspecified
    )


def is_safe_remote_image_url(url_str: str) -> bool:
    """Validate remote image URLs to allow only public http/https endpoints."""
    try:
        parsed = urllib.parse.urlparse(url_str)
    except ValueError:
        return False
    if parsed.scheme.lower() not in ("http", "https"):
        return False
    host = (parsed.hostname or "").strip().lower().rstrip(".")
    if not host:
        return False
    if host in ("localhost", "metadata.google.internal") or host.endswith(
        (".localhost", ".local", ".internal")
    ):
        return False
    try:
        if _is_disallowed_ip(ipaddress.ip_address(host)):
            return False
        return True
    except ValueError:
        pass

    try:
        infos = socket.getaddrinfo(host, parsed.port or (443 if parsed.scheme == "https" else 80))
        if not infos:
            return False
        for info in infos:
            addr = info[4][0]
            try:
                if _is_disallowed_ip(ipaddress.ip_address(addr)):
                    return False
            except ValueError:
                return False
    except OSError:
        return False
    return True


class _SafeRemoteImageRedirectHandler(urllib.request.HTTPRedirectHandler):
    """Re-validate every HTTP redirect target against SSRF rules before following."""

    def redirect_request(self, req, fp, code, msg, headers, newurl):  # type: ignore[override]
        resolved = urllib.parse.urljoin(req.full_url, newurl)
        if not is_safe_remote_image_url(resolved):
            raise urllib.error.URLError(f"Blocked unsafe redirect target: {resolved}")
        return super().redirect_request(req, fp, code, msg, headers, resolved)


def fetch_safe_remote_image(
    url_str: str,
    timeout: int = REMOTE_IMAGE_TIMEOUT_SEC,
    max_bytes: int = MAX_REMOTE_IMAGE_BYTES,
) -> Optional[bytes]:
    """Fetch a remote image while enforcing SSRF validation on the initial URL and all redirects."""
    if not is_safe_remote_image_url(url_str):
        return None
    req = urllib.request.Request(
        url_str,
        headers={
            "User-Agent": "VibeMail/1.0",
            "Accept": "image/*,*/*;q=0.8",
        },
    )
    opener = urllib.request.build_opener(_SafeRemoteImageRedirectHandler())
    try:
        with opener.open(req, timeout=timeout) as resp:
            final_url = resp.geturl() if hasattr(resp, "geturl") else url_str
            if final_url and not is_safe_remote_image_url(final_url):
                return None
            data = resp.read(max_bytes + 1)
        if not data or len(data) > max_bytes:
            return None
        return data
    except (urllib.error.URLError, OSError, ValueError):
        return None


def normalize_cid_url(url_str: str) -> str:
    """Normalize a cid: URL into a lowercase Content-ID lookup key."""
    raw = url_str[4:] if url_str.lower().startswith("cid:") else url_str
    return urllib.parse.unquote(raw).lstrip("/").strip("<> ").lower()


class SanitizedPlainTextEdit(QPlainTextEdit):
    """Plain-text canvas with 2px solid caret, sanitized paste, and Ctrl+Wheel zoom."""

    zoom_requested = pyqtSignal(int)
    send_requested = pyqtSignal()

    def keyPressEvent(self, event: QKeyEvent) -> None:
        if (
            event.modifiers() & Qt.KeyboardModifier.ControlModifier
            and event.key() in (Qt.Key.Key_Return, Qt.Key.Key_Enter)
        ):
            self.send_requested.emit()
            event.accept()
            return
        super().keyPressEvent(event)

    def __init__(self, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self.setCursorWidth(CARET_WIDTH_PX)
        self.setFrameShape(QPlainTextEdit.Shape.NoFrame)
        self.setTabChangesFocus(False)
        self.setLineWrapMode(QPlainTextEdit.LineWrapMode.WidgetWidth)

    def insertFromMimeData(self, source: Optional[QMimeData]) -> None:
        if source is None:
            return
        text = source.text()
        sanitized = text.replace("\r\n", "\n").replace("\r", "")
        self.insertPlainText(sanitized)

    def wheelEvent(self, event: QWheelEvent) -> None:
        if event.modifiers() & Qt.KeyboardModifier.ControlModifier:
            delta = 1 if event.angleDelta().y() > 0 else -1
            self.zoom_requested.emit(delta)
            event.accept()
            return
        super().wheelEvent(event)

    def insert_timestamp(self) -> None:
        stamp = time.strftime("[%Y-%m-%d %H:%M] ", time.localtime())
        self.insertPlainText(stamp)

    def insert_checklist(self) -> None:
        self.insertPlainText("- [ ] ")

    def insert_bullet(self) -> None:
        self.insertPlainText("• ")

    def highlight_matches(self, query: str, match_bg: str, active_bg: str, active_fg: str) -> int:
        selections: List[QTextEdit.ExtraSelection] = []
        if not query:
            self.setExtraSelections(selections)
            return 0

        doc = self.document()
        cursor = QTextCursor(doc)
        current_pos = self.textCursor().selectionStart()
        count = 0

        while True:
            cursor = doc.find(query, cursor)
            if cursor.isNull():
                break
            count += 1
            sel = QTextEdit.ExtraSelection()
            fmt = QTextCharFormat()
            if cursor.selectionStart() == current_pos:
                fmt.setBackground(QColor(active_bg))
                fmt.setForeground(QColor(active_fg))
            else:
                fmt.setBackground(QColor(match_bg))
            sel.format = fmt
            sel.cursor = cursor
            selections.append(sel)

        self.setExtraSelections(selections)
        return count


class SandboxedHtmlBrowser(QTextBrowser):
    """Privacy-first HTML email reader with offline cid: images and opt-in remote pictures."""

    zoom_requested = pyqtSignal(int)
    _remote_image_ready = pyqtSignal(int, str, object)

    def __init__(self, db: MailDatabase, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self.db = db
        self.active_message_id: Optional[int] = None
        self.remote_images_allowed: bool = False
        self._cid_map: Dict[str, bytes] = {}
        self._cid_loaded_for_id: Optional[int] = None
        self._remote_cache: Dict[str, bytes] = {}
        self._pending_remote_urls: Set[str] = set()
        self._failed_remote_urls: Set[str] = set()
        self._fetch_generation: int = 0
        self._last_html: str = ""

        self._remote_image_ready.connect(self._on_remote_image_ready)

        self.setOpenExternalLinks(False)
        self.setOpenLinks(False)
        self.setFrameShape(QFrame.Shape.NoFrame)
        self.setReadOnly(True)

    def setHtml(self, text: str) -> None:  # type: ignore[override]
        self._last_html = text
        super().setHtml(text)

    def set_active_message(
        self, message_id: Optional[int], allow_remote: bool = False
    ) -> None:
        if message_id != self.active_message_id:
            self._cid_map.clear()
            self._cid_loaded_for_id = None
            self._failed_remote_urls.clear()
            self._fetch_generation += 1
        self.active_message_id = message_id
        self.remote_images_allowed = allow_remote

    def set_remote_images_allowed(self, allowed: bool) -> None:
        self.remote_images_allowed = allowed
        if allowed:
            self._failed_remote_urls.clear()

    def _ensure_cid_map(self) -> None:
        if self.active_message_id is None:
            self._cid_map.clear()
            self._cid_loaded_for_id = None
            return
        if self._cid_loaded_for_id == self.active_message_id:
            return
        self._cid_map.clear()
        for att in self.db.get_attachments(self.active_message_id):
            cid_key = att.content_id.strip("<> ").lower()
            if cid_key and att.payload:
                self._cid_map[cid_key] = att.payload
        self._cid_loaded_for_id = self.active_message_id

    def _schedule_remote_fetch(self, url_str: str) -> None:
        if url_str in self._pending_remote_urls or url_str in self._failed_remote_urls:
            return
        self._pending_remote_urls.add(url_str)
        gen = self._fetch_generation

        def _worker() -> None:
            data = fetch_safe_remote_image(url_str)
            try:
                self._remote_image_ready.emit(gen, url_str, data)
            except RuntimeError:
                pass

        threading.Thread(target=_worker, daemon=True).start()

    def _on_remote_image_ready(self, gen: int, url_str: str, data: object) -> None:
        self._pending_remote_urls.discard(url_str)
        if gen != self._fetch_generation:
            return
        if isinstance(data, bytes) and data:
            self._remote_cache[url_str] = data
            if self.remote_images_allowed and self._last_html:
                v_bar = self.verticalScrollBar()
                h_bar = self.horizontalScrollBar()
                v_pos = v_bar.value() if v_bar is not None else 0
                h_pos = h_bar.value() if h_bar is not None else 0
                super().setHtml(self._last_html)
                if v_bar is not None:
                    v_bar.setValue(v_pos)
                if h_bar is not None:
                    h_bar.setValue(h_pos)
            else:
                self.document().markContentsDirty(0, self.document().characterCount())
            self.viewport().update()
        else:
            self._failed_remote_urls.add(url_str)

    def loadResource(self, res_type: int, url: QUrl):  # type: ignore[override]
        image_res_val = getattr(
            QTextDocument.ResourceType.ImageResource,
            "value",
            int(QTextDocument.ResourceType.ImageResource),
        )
        res_val = getattr(res_type, "value", int(res_type))
        if res_val != image_res_val:
            return QByteArray()

        scheme = url.scheme().lower()
        if scheme == "cid":
            self._ensure_cid_map()
            cid_key = normalize_cid_url(url.toString())
            payload = self._cid_map.get(cid_key)
            return QByteArray(payload) if payload else QByteArray()

        if scheme in ("http", "https"):
            if not self.remote_images_allowed:
                return QByteArray()
            url_str = url.toString()
            cached = self._remote_cache.get(url_str)
            if cached is not None:
                return QByteArray(cached)
            self._schedule_remote_fetch(url_str)
            return QByteArray()

        # Block file: and all other external schemes
        return QByteArray()

    def clear_session_cache(self) -> None:
        self._fetch_generation += 1
        self._cid_map.clear()
        self._remote_cache.clear()
        self._pending_remote_urls.clear()
        self._failed_remote_urls.clear()
        self._last_html = ""
        self._cid_loaded_for_id = None
        self.active_message_id = None
        self.remote_images_allowed = False
        self.clear()

    def wheelEvent(self, event: QWheelEvent) -> None:
        if event.modifiers() & Qt.KeyboardModifier.ControlModifier:
            delta = 1 if event.angleDelta().y() > 0 else -1
            self.zoom_requested.emit(delta)
            event.accept()
            return
        super().wheelEvent(event)

    def highlight_matches(self, query: str, match_bg: str, active_bg: str, active_fg: str) -> int:
        selections: List[QTextEdit.ExtraSelection] = []
        if not query:
            self.setExtraSelections(selections)
            return 0

        doc = self.document()
        cursor = QTextCursor(doc)
        current_pos = self.textCursor().selectionStart()
        count = 0

        while True:
            cursor = doc.find(query, cursor)
            if cursor.isNull():
                break
            count += 1
            sel = QTextEdit.ExtraSelection()
            fmt = QTextCharFormat()
            if cursor.selectionStart() == current_pos:
                fmt.setBackground(QColor(active_bg))
                fmt.setForeground(QColor(active_fg))
            else:
                fmt.setBackground(QColor(match_bg))
            sel.format = fmt
            sel.cursor = cursor
            selections.append(sel)

        self.setExtraSelections(selections)
        return count


class MessageRowDelegate(QStyledItemDelegate):
    """Zero-chrome custom row painter: sender, tabular date, subject, and snippet with no borders."""

    def __init__(self, theme: ThemeManager, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self.theme = theme

    def sizeHint(self, option: QStyleOptionViewItem, index) -> QSize:
        fm = QFontMetrics(self.theme.state.active_font())
        line_h = fm.height()
        return QSize(option.rect.width(), line_h * 3 + 22)

    def paint(self, painter: QPainter, option: QStyleOptionViewItem, index) -> None:
        msg: Optional[MailMessage] = index.data(Qt.ItemDataRole.UserRole)
        if msg is None:
            return

        painter.save()
        p = self.theme.palette
        is_selected = bool(option.state & QStyle.StateFlag.State_Selected)
        is_hover = bool(option.state & QStyle.StateFlag.State_MouseOver)

        if is_selected:
            bg_color = QColor(p["sel_bg"])
            primary_fg = QColor(p["sel_fg"])
            secondary_fg = QColor(p["sel_fg"])
            meta_fg = QColor(p["sel_fg"])
            meta_fg.setAlpha(190)
        elif is_hover:
            bg_color = QColor(p["match_bg"])
            primary_fg = QColor(p["active"])
            secondary_fg = QColor(p["fg"])
            meta_fg = QColor(p["meta"])
        else:
            bg_color = QColor(p["canvas"])
            primary_fg = QColor(p["active"])
            secondary_fg = QColor(p["fg"])
            meta_fg = QColor(p["meta"])

        painter.fillRect(option.rect, bg_color)

        pad_x = 12
        pad_y = 9
        inner = option.rect.adjusted(pad_x, pad_y, -pad_x, -pad_y)

        base_font = self.theme.state.active_font(bold=not msg.is_read)
        meta_font = self.theme.state.active_font(delta_pt=-2, bold=False)
        sub_font = self.theme.state.active_font(delta_pt=-1, bold=not msg.is_read)

        fm_base = QFontMetrics(base_font)
        fm_meta = QFontMetrics(meta_font)
        fm_sub = QFontMetrics(sub_font)

        # Row 1: Sender + Star marker + Right-aligned Date
        date_text = msg.date_display
        date_w = fm_meta.horizontalAdvance(date_text) + 12

        prefix = "★ " if msg.is_starred else ("• " if not msg.is_read else "")
        sender_text = fm_base.elidedText(
            f"{prefix}{msg.sender}",
            Qt.TextElideMode.ElideRight,
            max(40, inner.width() - date_w),
        )

        row1_h = fm_base.height()
        painter.setFont(base_font)
        painter.setPen(primary_fg if not msg.is_read or is_selected else secondary_fg)
        painter.drawText(
            QRect(inner.left(), inner.top(), inner.width() - date_w, row1_h),
            Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter,
            sender_text,
        )

        painter.setFont(meta_font)
        painter.setPen(meta_fg)
        painter.drawText(
            QRect(inner.right() - date_w, inner.top(), date_w, row1_h),
            Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter,
            date_text,
        )

        # Row 2: Subject
        row2_y = inner.top() + row1_h + 2
        row2_h = fm_sub.height()
        subject_text = fm_sub.elidedText(
            msg.subject, Qt.TextElideMode.ElideRight, inner.width()
        )
        painter.setFont(sub_font)
        painter.setPen(primary_fg if not msg.is_read or is_selected else secondary_fg)
        painter.drawText(
            QRect(inner.left(), row2_y, inner.width(), row2_h),
            Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter,
            subject_text,
        )

        # Row 3: Snippet
        row3_y = row2_y + row2_h + 2
        row3_h = fm_meta.height()
        snippet_text = fm_meta.elidedText(
            msg.snippet, Qt.TextElideMode.ElideRight, inner.width()
        )
        painter.setFont(meta_font)
        painter.setPen(meta_fg)
        painter.drawText(
            QRect(inner.left(), row3_y, inner.width(), row3_h),
            Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter,
            snippet_text,
        )

        painter.restore()


class InlineFindReplaceBar(QWidget):
    """Inline bottom search / find-and-replace bar with zero chrome."""

    query_changed = pyqtSignal(str)
    find_next_requested = pyqtSignal(str)
    replace_one_requested = pyqtSignal(str, str)
    replace_all_requested = pyqtSignal(str, str)
    closed = pyqtSignal()

    def __init__(self, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self._replace_mode = False

        layout = QHBoxLayout(self)
        layout.setContentsMargins(0, 10, 0, 0)
        layout.setSpacing(12)

        self.search_input = QLineEdit()
        self.search_input.setObjectName("SearchInput")
        self.search_input.setPlaceholderText("find in folder & message...")
        self.search_input.textChanged.connect(self.query_changed.emit)
        self.search_input.returnPressed.connect(
            lambda: self.find_next_requested.emit(self.search_input.text())
        )
        layout.addWidget(self.search_input, 2)

        self.replace_input = QLineEdit()
        self.replace_input.setObjectName("SearchInput")
        self.replace_input.setPlaceholderText("replace with... (Enter one · Ctrl+Enter all · Esc)")
        self.replace_input.returnPressed.connect(
            lambda: self.replace_one_requested.emit(
                self.search_input.text(), self.replace_input.text()
            )
        )
        layout.addWidget(self.replace_input, 2)

        self.match_label = QLabel("")
        self.match_label.setObjectName("MetaLabel")
        layout.addWidget(self.match_label)

        self.setVisible(False)
        self._set_replace_visible(False)

    def _set_replace_visible(self, visible: bool) -> None:
        self._replace_mode = visible
        self.replace_input.setVisible(visible)

    def open_bar(self, replace_mode: bool = False) -> None:
        self._set_replace_visible(replace_mode)
        self.setVisible(True)
        self.search_input.setFocus()
        self.search_input.selectAll()

    def hide_bar(self) -> None:
        self.search_input.clear()
        self.replace_input.clear()
        self.match_label.clear()
        self.setVisible(False)
        self.closed.emit()

    def set_match_summary(self, text: str) -> None:
        self.match_label.setText(text)


class VibeMailWindow(QMainWindow):
    """Zero-chrome, distraction-free Linux desktop email client."""

    TELEMETRY_MODES = ("compact", "standard", "verbose")

    def __init__(self, app: QApplication) -> None:
        super().__init__()
        self.app = app
        self.theme = ThemeManager()
        self.db = MailDatabase()
        self.mail_client = MailClientController(self.db)

        self.current_folder = "INBOX"
        self.current_query = ""
        self.current_messages: List[MailMessage] = []
        self.active_message: Optional[MailMessage] = None
        self.prefer_html = True
        self.remote_images_allowed = False
        self.sync_status = "ready"
        self.telemetry_mode_idx = 1
        self.is_frameless = False
        self._reply_in_reply_to = ""
        self._editing_draft_id: Optional[int] = None
        self._exiting = False
        self._compose_attachments: List[str] = []
        self._previous_page: Optional[QWidget] = None

        self.setWindowTitle("VibeMail")
        self.resize(1240, 780)
        self.setMinimumSize(640, 420)
        self.setMenuBar(None)  # Zero native chrome
        self.setMouseTracking(True)
        self.setAcceptDrops(True)

        icon_path = Path(__file__).resolve().parent / "icon.svg"
        if icon_path.exists():
            self.setWindowIcon(QIcon(str(icon_path)))

        self._build_ui()
        self._wire_shortcuts()
        self._wire_mail_signals()
        self.theme.apply(self.app)

        # Install event filter globally to support Alt+Drag, 24px margin drag, and 8px edge resize
        self.app.installEventFilter(self)

        # Hydrate instantly from local SQLite cache
        self.refresh_message_list(select_first=True)

        # Background IMAP sync timer (every 3 minutes if configured)
        self.sync_timer = QTimer(self)
        self.sync_timer.setInterval(180_000)
        self.sync_timer.timeout.connect(self.trigger_sync)
        self.sync_timer.start()

        # Kick off an initial non-blocking sync if an account is already configured
        if self.db.load_account_config().imap_host:
            QTimer.singleShot(250, self.trigger_sync)

    # ------------------------------------------------------------------
    # UI Construction (Strict 24px viewport margins + 24px pane gutter)
    # ------------------------------------------------------------------
    def _build_ui(self) -> None:
        self.canvas = QWidget()
        self.canvas.setMouseTracking(True)
        self.setCentralWidget(self.canvas)

        root_layout = QVBoxLayout(self.canvas)
        root_layout.setContentsMargins(
            VIEWPORT_MARGIN_PX,
            VIEWPORT_MARGIN_PX,
            VIEWPORT_MARGIN_PX,
            VIEWPORT_MARGIN_PX,
        )
        root_layout.setSpacing(0)

        # Main two-pane workspace separated purely by 24px whitespace gutter
        workspace_layout = QHBoxLayout()
        workspace_layout.setContentsMargins(0, 0, 0, 0)
        workspace_layout.setSpacing(PANE_GUTTER_PX)
        root_layout.addLayout(workspace_layout, 1)

        # Left Pane: Message List
        self.message_list = QListWidget()
        self.message_list.setMouseTracking(True)
        self.message_list.setHorizontalScrollBarPolicy(
            Qt.ScrollBarPolicy.ScrollBarAlwaysOff
        )
        self.message_list.setVerticalScrollMode(
            QListWidget.ScrollMode.ScrollPerPixel
        )
        self.message_delegate = MessageRowDelegate(self.theme, self.message_list)
        self.message_list.setItemDelegate(self.message_delegate)
        self.message_list.currentRowChanged.connect(self._on_message_selected)
        self.message_list.setMinimumWidth(260)
        workspace_layout.addWidget(self.message_list, 38)

        # Right Pane: Stacked Reading / Compose / Folder Switcher / Account / Shortcuts
        self.right_stack = QStackedWidget()
        self.right_stack.setMouseTracking(True)
        workspace_layout.addWidget(self.right_stack, 62)

        self._build_reading_page()
        self._build_compose_page()
        self._build_folder_page()
        self._build_account_page()
        self._build_shortcuts_page()
        self.right_stack.setCurrentWidget(self.reading_page)

        # Inline Find & Replace bar (hidden until Ctrl+F / Ctrl+H)
        self.find_bar = InlineFindReplaceBar(self.canvas)
        self.find_bar.query_changed.connect(self._on_find_query_changed)
        self.find_bar.find_next_requested.connect(self._on_find_next)
        self.find_bar.replace_one_requested.connect(self._on_replace_one)
        self.find_bar.replace_all_requested.connect(self._on_replace_all)
        self.find_bar.closed.connect(self._on_find_closed)
        root_layout.addWidget(self.find_bar)

        # Bottom-right Whisper-Quiet Telemetry Anchor
        telemetry_row = QHBoxLayout()
        telemetry_row.setContentsMargins(0, 12, 0, 0)
        telemetry_row.setSpacing(12)
        telemetry_row.addStretch(1)

        self.telemetry_label = QLabel("")
        self.telemetry_label.setObjectName("MetaLabel")
        self.telemetry_label.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.telemetry_label.mousePressEvent = self._on_telemetry_clicked  # type: ignore[method-assign]
        telemetry_row.addWidget(self.telemetry_label)
        root_layout.addLayout(telemetry_row)

    def _build_reading_page(self) -> None:
        self.reading_page = QWidget()
        layout = QVBoxLayout(self.reading_page)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(10)

        self.read_subject = QLabel("")
        self.read_subject.setObjectName("SubjectLabel")
        self.read_subject.setWordWrap(True)
        self.read_subject.setTextInteractionFlags(
            Qt.TextInteractionFlag.TextSelectableByMouse
        )
        layout.addWidget(self.read_subject)

        self.read_meta = QLabel("")
        self.read_meta.setObjectName("HeaderMeta")
        self.read_meta.setWordWrap(True)
        self.read_meta.setTextInteractionFlags(
            Qt.TextInteractionFlag.TextSelectableByMouse
        )
        layout.addWidget(self.read_meta)

        self.read_attachments = QLabel("")
        self.read_attachments.setObjectName("MetaLabel")
        self.read_attachments.setWordWrap(True)
        self.read_attachments.setVisible(False)
        layout.addWidget(self.read_attachments)

        self.reader_stack = QStackedWidget()
        self.read_body = SanitizedPlainTextEdit()
        self.read_body.setReadOnly(True)
        self.read_body.zoom_requested.connect(self._adjust_zoom)

        self.read_html = SandboxedHtmlBrowser(self.db)
        self.read_html.zoom_requested.connect(self._adjust_zoom)

        self.reader_stack.addWidget(self.read_body)
        self.reader_stack.addWidget(self.read_html)
        self.reader_stack.setCurrentWidget(self.read_body)
        layout.addWidget(self.reader_stack, 1)

        self.right_stack.addWidget(self.reading_page)

    def _build_compose_page(self) -> None:
        self.compose_page = QWidget()
        layout = QVBoxLayout(self.compose_page)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(8)

        self.compose_to = QLineEdit()
        self.compose_to.setObjectName("InlineField")
        self.compose_to.setPlaceholderText("to")
        layout.addWidget(self.compose_to)

        self.compose_cc = QLineEdit()
        self.compose_cc.setObjectName("InlineField")
        self.compose_cc.setPlaceholderText("cc")
        layout.addWidget(self.compose_cc)

        self.compose_subject = QLineEdit()
        self.compose_subject.setObjectName("InlineField")
        self.compose_subject.setPlaceholderText("subject")
        layout.addWidget(self.compose_subject)

        self.compose_attachments_label = QLabel("")
        self.compose_attachments_label.setObjectName("MetaLabel")
        self.compose_attachments_label.setWordWrap(True)
        self.compose_attachments_label.setVisible(False)
        layout.addWidget(self.compose_attachments_label)

        self.compose_body = SanitizedPlainTextEdit()
        self.compose_body.setPlaceholderText("message...")
        self.compose_body.zoom_requested.connect(self._adjust_zoom)
        self.compose_body.send_requested.connect(self.send_composed_email)
        layout.addWidget(self.compose_body, 1)

        compose_hint = QLabel("Alt+S send · Ctrl+O / drop attach · Ctrl+Shift+X clear · Ctrl+S draft · Esc")
        compose_hint.setObjectName("HintLabel")
        layout.addWidget(compose_hint)

        self.right_stack.addWidget(self.compose_page)

    def _build_folder_page(self) -> None:
        self.folder_page = QWidget()
        layout = QVBoxLayout(self.folder_page)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(12)

        title = QLabel("Folders")
        title.setObjectName("SubjectLabel")
        layout.addWidget(title)

        hint = QLabel("1–5 · Esc")
        hint.setObjectName("HintLabel")
        layout.addWidget(hint)

        self.folder_list = QListWidget()
        self.folder_list.itemActivated.connect(self._on_folder_chosen)
        self.folder_list.itemClicked.connect(self._on_folder_chosen)
        layout.addWidget(self.folder_list, 1)

        self.right_stack.addWidget(self.folder_page)

    def _build_account_page(self) -> None:
        self.account_page = QWidget()
        layout = QVBoxLayout(self.account_page)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(10)

        title = QLabel("Account")
        title.setObjectName("SubjectLabel")
        layout.addWidget(title)

        self.acc_name = QLineEdit()
        self.acc_name.setObjectName("SearchInput")
        self.acc_name.setPlaceholderText("name")
        layout.addWidget(self.acc_name)

        self.acc_email = QLineEdit()
        self.acc_email.setObjectName("SearchInput")
        self.acc_email.setPlaceholderText("email (user@gmail.com)")
        layout.addWidget(self.acc_email)

        self.acc_imap_host = QLineEdit()
        self.acc_imap_host.setObjectName("SearchInput")
        self.acc_imap_host.setPlaceholderText("imap (imap.gmail.com)")
        layout.addWidget(self.acc_imap_host)

        self.acc_imap_port = QLineEdit()
        self.acc_imap_port.setObjectName("SearchInput")
        self.acc_imap_port.setPlaceholderText("993")
        layout.addWidget(self.acc_imap_port)

        self.acc_smtp_host = QLineEdit()
        self.acc_smtp_host.setObjectName("SearchInput")
        self.acc_smtp_host.setPlaceholderText("smtp (smtp.gmail.com)")
        layout.addWidget(self.acc_smtp_host)

        self.acc_smtp_port = QLineEdit()
        self.acc_smtp_port.setObjectName("SearchInput")
        self.acc_smtp_port.setPlaceholderText("465")
        layout.addWidget(self.acc_smtp_port)

        self.acc_starttls = QCheckBox("STARTTLS (587)")
        layout.addWidget(self.acc_starttls)

        self.acc_password = QLineEdit()
        self.acc_password.setObjectName("SearchInput")
        self.acc_password.setEchoMode(QLineEdit.EchoMode.Password)
        self.acc_password.setPlaceholderText("Gmail App Password or OAuth token")
        self.acc_password.returnPressed.connect(self._save_account_settings)
        layout.addWidget(self.acc_password)

        for field in (
            self.acc_name,
            self.acc_email,
            self.acc_imap_host,
            self.acc_imap_port,
            self.acc_smtp_host,
            self.acc_smtp_port,
        ):
            field.returnPressed.connect(self._save_account_settings)

        hint = QLabel("Ctrl+Shift+G Gmail · Enter save · Esc")
        hint.setObjectName("HintLabel")
        layout.addWidget(hint)
        layout.addStretch(1)

        self.right_stack.addWidget(self.account_page)

    def _build_shortcuts_page(self) -> None:
        self.shortcuts_page = QWidget()
        layout = QVBoxLayout(self.shortcuts_page)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(10)

        title = QLabel("Shortcuts")
        title.setObjectName("SubjectLabel")
        layout.addWidget(title)

        self.command_filter = QLineEdit()
        self.command_filter.setObjectName("SearchInput")
        self.command_filter.setPlaceholderText("filter...")
        self.command_filter.textChanged.connect(self._populate_command_menu)
        self.command_filter.returnPressed.connect(self._execute_selected_command)
        layout.addWidget(self.command_filter)

        self.command_list = QListWidget()
        self.command_list.itemActivated.connect(self._on_command_item_activated)
        self.command_list.itemClicked.connect(self._on_command_item_activated)
        layout.addWidget(self.command_list, 1)

        self._command_registry = [
            ("Account / Gmail", "Ctrl+,", self.open_account_config),
            ("Gmail preset", "Ctrl+Shift+G", self.apply_gmail_preset),
            ("Compose", "c", self.start_compose),
            ("Reply", "r", self.start_reply),
            ("Forward", "f", self.start_forward),
            ("Send draft", "Alt+S / Ctrl+Enter", self._send_if_composing),
            ("Attach files", "Ctrl+O", self.attach_files_to_compose),
            ("Clear attachments", "Ctrl+Shift+X", self.clear_compose_attachments),
            ("Save draft", "Ctrl+S", self._save_draft_if_composing),
            ("Archive", "e", self.archive_active),
            ("Read / unread", "u", self.toggle_read_active),
            ("Star", "s", self.toggle_star_active),
            ("Trash", "# / Del", self.trash_active),
            ("Folders", "g / 1–5", self.open_folder_switcher),
            ("Sync", "Ctrl+R", self.trigger_sync),
            ("Resync cache (HTML)", "Ctrl+Shift+R", self.resync_clear_cache),
            ("HTML / plain view", "Ctrl+Shift+H", self.toggle_html_view),
            ("Load / block pictures", "Ctrl+Shift+P", self.toggle_remote_images),
            ("Find", "Ctrl+F", lambda: self.find_bar.open_bar(replace_mode=False)),
            ("Find & replace", "Ctrl+H", lambda: self.find_bar.open_bar(replace_mode=True)),
            ("Dark / light", "Ctrl+Shift+D", self.toggle_theme),
            ("Mono / sans", "Ctrl+M", self.toggle_font_family),
            ("Zoom in", "Ctrl+=", lambda: self._adjust_zoom(1)),
            ("Zoom out", "Ctrl+-", lambda: self._adjust_zoom(-1)),
            ("Reset zoom", "Ctrl+0", self._reset_zoom),
            ("Telemetry", "Ctrl+I", self.cycle_telemetry_detail),
            ("Timestamp", "Ctrl+T", self._insert_timestamp),
            ("Checklist", "Ctrl+Shift+L", self._insert_checklist),
            ("Bullet", "Ctrl+Shift+B", self._insert_bullet),
            ("Copy body", "Ctrl+Shift+C", self._copy_active_body),
            ("Save attachments", "Ctrl+Shift+A", self.save_active_attachments),
            ("Frameless", "F11", self.toggle_frameless),
            ("Wipe & exit", "Ctrl+Q", self.wipe_and_exit),
        ]

        self.right_stack.addWidget(self.shortcuts_page)

    def _populate_command_menu(self, query: str = "") -> None:
        q = query.strip().lower()
        self.command_list.clear()
        for label, keys, handler in self._command_registry:
            if q and q not in label.lower() and q not in keys.lower():
                continue
            item = QListWidgetItem(f"{keys:<16} {label}")
            item.setData(Qt.ItemDataRole.UserRole, handler)
            self.command_list.addItem(item)
        if self.command_list.count() > 0:
            self.command_list.setCurrentRow(0)

    def _execute_selected_command(self) -> None:
        item = self.command_list.currentItem()
        if item is not None:
            self._on_command_item_activated(item)

    def _on_command_item_activated(self, item: QListWidgetItem) -> None:
        handler = item.data(Qt.ItemDataRole.UserRole)
        prev = self._previous_page
        self._previous_page = None
        if handler in (self._send_if_composing, self._save_draft_if_composing, self.attach_files_to_compose, self.clear_compose_attachments) and prev == self.compose_page:
            self.right_stack.setCurrentWidget(self.compose_page)
        else:
            self.right_stack.setCurrentWidget(self.reading_page)
        if callable(handler):
            handler()

    # ------------------------------------------------------------------
    # Shortcuts & Mail Signals
    # ------------------------------------------------------------------
    def _add_shortcut(self, seq: str, handler) -> QShortcut:
        sc = QShortcut(QKeySequence(seq), self)
        sc.activated.connect(handler)
        return sc

    def _wire_shortcuts(self) -> None:
        self._add_shortcut("F1", self.toggle_shortcuts_overlay)
        self._add_shortcut("Ctrl+Q", self.wipe_and_exit)
        self._add_shortcut("Escape", self.handle_escape)
        self._add_shortcut("Ctrl+F", lambda: self.find_bar.open_bar(replace_mode=False))
        self._add_shortcut("Ctrl+H", lambda: self.find_bar.open_bar(replace_mode=True))
        self._add_shortcut("Ctrl+Shift+H", self.toggle_html_view)
        self._add_shortcut("Ctrl+Shift+P", self.toggle_remote_images)
        self._add_shortcut("Ctrl+Shift+R", self.resync_clear_cache)
        self._add_shortcut("Ctrl+Shift+D", self.toggle_theme)
        self._add_shortcut("Ctrl+M", self.toggle_font_family)
        self._add_shortcut("Ctrl+I", self.cycle_telemetry_detail)
        self._add_shortcut("Ctrl+=", lambda: self._adjust_zoom(1))
        self._add_shortcut("Ctrl++", lambda: self._adjust_zoom(1))
        self._add_shortcut("Ctrl+-", lambda: self._adjust_zoom(-1))
        self._add_shortcut("Ctrl+0", self._reset_zoom)
        self._add_shortcut("F11", self.toggle_frameless)
        self._add_shortcut("Ctrl+Shift+F", self.toggle_frameless)
        self._add_shortcut("Ctrl+T", self._insert_timestamp)
        self._add_shortcut("Ctrl+Shift+L", self._insert_checklist)
        self._add_shortcut("Ctrl+Shift+B", self._insert_bullet)
        self._add_shortcut("Ctrl+Shift+C", self._copy_active_body)
        self._add_shortcut("Ctrl+Shift+A", self._handle_attachment_shortcut)
        self._add_shortcut("Ctrl+O", self.attach_files_to_compose)
        self._add_shortcut("Ctrl+Shift+X", self.clear_compose_attachments)
        self._add_shortcut("Ctrl+Return", self._send_or_replace_all)
        self._add_shortcut("Alt+S", self._send_if_composing)
        self._add_shortcut("Ctrl+S", self._save_draft_if_composing)
        self._add_shortcut("Ctrl+R", self.trigger_sync)
        self._add_shortcut("Ctrl+G", self.open_folder_switcher)
        self._add_shortcut("Ctrl+Shift+G", self.apply_gmail_preset)
        self._add_shortcut("Ctrl+,", self.open_account_config)

    def _wire_mail_signals(self) -> None:
        w = self.mail_client.worker
        w.sync_started.connect(self._on_sync_started)
        w.sync_finished.connect(self._on_sync_finished)
        w.sync_failed.connect(self._on_sync_failed)
        w.mutation_failed.connect(self._on_sync_failed)
        w.send_finished.connect(self._on_send_finished)
        w.send_failed.connect(self._on_send_failed)

    # ------------------------------------------------------------------
    # Single-Key Mail Navigation (when not typing inside an input)
    # ------------------------------------------------------------------
    def _is_text_input_focused(self) -> bool:
        focus = self.app.focusWidget()
        if isinstance(focus, QLineEdit):
            return True
        if isinstance(focus, QPlainTextEdit) and not focus.isReadOnly():
            return True
        return False

    def keyPressEvent(self, event: QKeyEvent) -> None:
        if not self._is_text_input_focused() and event.modifiers() in (
            Qt.KeyboardModifier.NoModifier,
            Qt.KeyboardModifier.ShiftModifier,
        ):
            key = event.key()
            text = event.text()
            current_page = self.right_stack.currentWidget()

            if current_page == self.folder_page:
                if key == Qt.Key.Key_J:
                    self._move_list_selection(self.folder_list, 1)
                    return
                if key == Qt.Key.Key_K:
                    self._move_list_selection(self.folder_list, -1)
                    return
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    item = self.folder_list.currentItem()
                    if item is not None:
                        self._on_folder_chosen(item)
                    return
                if text in ("1", "2", "3", "4", "5"):
                    idx = int(text) - 1
                    if 0 <= idx < len(DEFAULT_FOLDERS):
                        self.switch_folder(DEFAULT_FOLDERS[idx])
                        return
                super().keyPressEvent(event)
                return

            if current_page == self.shortcuts_page:
                if self.app.focusWidget() is not self.command_filter:
                    if key == Qt.Key.Key_J:
                        self._move_list_selection(self.command_list, 1)
                        return
                    if key == Qt.Key.Key_K:
                        self._move_list_selection(self.command_list, -1)
                        return
                    if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                        self._execute_selected_command()
                        return
                super().keyPressEvent(event)
                return

            if current_page == self.reading_page:
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter) and self.current_folder == "Drafts" and self.active_message:
                    self.edit_active_draft()
                    return
                if key == Qt.Key.Key_J:
                    self._move_selection(1)
                    return
                if key == Qt.Key.Key_K:
                    self._move_selection(-1)
                    return
                if text == "c":
                    self.start_compose()
                    return
                if text == "r":
                    self.start_reply()
                    return
                if text == "f":
                    self.start_forward()
                    return
                if text == "e":
                    self.archive_active()
                    return
                if text == "u":
                    self.toggle_read_active()
                    return
                if text == "s":
                    self.toggle_star_active()
                    return
                if text == "#" or key == Qt.Key.Key_Delete:
                    self.trash_active()
                    return
                if text == "g":
                    self.open_folder_switcher()
                    return
                if text in ("1", "2", "3", "4", "5"):
                    idx = int(text) - 1
                    if 0 <= idx < len(DEFAULT_FOLDERS):
                        self.switch_folder(DEFAULT_FOLDERS[idx])
                        return
        super().keyPressEvent(event)

    # ------------------------------------------------------------------
    # Wayland & X11 Frameless Window Move / Edge Resize Event Filter
    # ------------------------------------------------------------------
    def _edges_at_pos(self, pos: QPoint) -> Qt.Edge:
        edges = Qt.Edge(0)
        rect = self.rect()
        m = EDGE_RESIZE_MARGIN_PX
        if pos.x() <= m:
            edges |= Qt.Edge.LeftEdge
        elif pos.x() >= rect.width() - m:
            edges |= Qt.Edge.RightEdge
        if pos.y() <= m:
            edges |= Qt.Edge.TopEdge
        elif pos.y() >= rect.height() - m:
            edges |= Qt.Edge.BottomEdge
        return edges

    def _in_viewport_margin(self, pos: QPoint) -> bool:
        rect = self.rect()
        m = VIEWPORT_MARGIN_PX
        return (
            pos.x() < m
            or pos.x() > rect.width() - m
            or pos.y() < m
            or pos.y() > rect.height() - m
        )

    def _update_edge_cursor(self, edges: Qt.Edge) -> None:
        if edges in (
            Qt.Edge.LeftEdge | Qt.Edge.TopEdge,
            Qt.Edge.RightEdge | Qt.Edge.BottomEdge,
        ):
            self.setCursor(Qt.CursorShape.SizeFDiagCursor)
        elif edges in (
            Qt.Edge.RightEdge | Qt.Edge.TopEdge,
            Qt.Edge.LeftEdge | Qt.Edge.BottomEdge,
        ):
            self.setCursor(Qt.CursorShape.SizeBDiagCursor)
        elif edges in (Qt.Edge.LeftEdge, Qt.Edge.RightEdge):
            self.setCursor(Qt.CursorShape.SizeHorCursor)
        elif edges in (Qt.Edge.TopEdge, Qt.Edge.BottomEdge):
            self.setCursor(Qt.CursorShape.SizeVerCursor)
        else:
            self.unsetCursor()

    def _handle_dropped_files(self, files: List[str]) -> None:
        if self.right_stack.currentWidget() != self.compose_page:
            self.start_compose()
        for f in files:
            if f not in self._compose_attachments:
                self._compose_attachments.append(f)
        self._update_compose_attachments_ui()
        self.sync_status = f"{len(self._compose_attachments)} file(s) attached"
        self.update_telemetry()
        (self.compose_body if self.compose_to.text().strip() else self.compose_to).setFocus()

    def eventFilter(self, obj, event: QEvent) -> bool:
        if (
            event.type() in (QEvent.Type.DragEnter, QEvent.Type.DragMove, QEvent.Type.Drop)
            and self.isVisible()
            and isinstance(obj, QWidget)
            and (obj is self or self.isAncestorOf(obj))
        ):
            mime = event.mimeData()
            if mime is not None and mime.hasUrls():
                files = [
                    u.toLocalFile()
                    for u in mime.urls()
                    if u.isLocalFile() and Path(u.toLocalFile()).is_file()
                ]
                if files:
                    if event.type() == QEvent.Type.Drop:
                        self._handle_dropped_files(files)
                    event.acceptProposedAction()
                    return True

        if (
            isinstance(event, QKeyEvent)
            and self.isVisible()
            and self.right_stack.currentWidget() == self.compose_page
            and obj in (self.compose_to, self.compose_cc, self.compose_subject, self.compose_body, self.compose_body.viewport())
            and (event.modifiers() & Qt.KeyboardModifier.ControlModifier)
            and event.key() in (Qt.Key.Key_Return, Qt.Key.Key_Enter)
        ):
            if event.type() == QEvent.Type.ShortcutOverride:
                event.accept()
                return True
            if event.type() == QEvent.Type.KeyPress:
                self.send_composed_email()
                return True

        if (
            event.type() == QEvent.Type.KeyPress
            and isinstance(event, QKeyEvent)
            and self.isVisible()
            and event.modifiers()
            in (Qt.KeyboardModifier.NoModifier, Qt.KeyboardModifier.ShiftModifier)
        ):
            current_page = self.right_stack.currentWidget()
            if obj is self.folder_list and current_page == self.folder_page:
                if event.key() in (
                    Qt.Key.Key_J,
                    Qt.Key.Key_K,
                    Qt.Key.Key_Return,
                    Qt.Key.Key_Enter,
                ) or event.text() in ("1", "2", "3", "4", "5"):
                    self.keyPressEvent(event)
                    return True
            elif (
                obj is self.command_list
                and current_page == self.shortcuts_page
                and self.app.focusWidget() is not self.command_filter
            ):
                if event.key() in (
                    Qt.Key.Key_J,
                    Qt.Key.Key_K,
                    Qt.Key.Key_Return,
                    Qt.Key.Key_Enter,
                ):
                    self.keyPressEvent(event)
                    return True
            elif (
                obj in (self.message_list, self.read_body, self.read_html)
                and current_page == self.reading_page
            ):
                if (
                    event.key() in (Qt.Key.Key_J, Qt.Key.Key_K, Qt.Key.Key_Delete)
                    or event.text()
                    in ("c", "r", "f", "e", "u", "s", "#", "g", "1", "2", "3", "4", "5")
                ):
                    self.keyPressEvent(event)
                    return True

        if (
            isinstance(event, QMouseEvent)
            and self.isVisible()
            and isinstance(obj, QWidget)
            and (obj is self or self.isAncestorOf(obj))
            and obj.window() is self
        ):
            win_pos = self.mapFromGlobal(event.globalPosition().toPoint())
            if self.rect().contains(win_pos):
                if event.type() == QEvent.Type.MouseMove and self.is_frameless:
                    self._update_edge_cursor(self._edges_at_pos(win_pos))
                elif (
                    event.type() == QEvent.Type.MouseButtonPress
                    and event.button() == Qt.MouseButton.LeftButton
                ):
                    handle = self.windowHandle()
                    if handle is not None:
                        if self.is_frameless:
                            edges = self._edges_at_pos(win_pos)
                            if edges != Qt.Edge(0):
                                handle.startSystemResize(edges)
                                return True
                            if self._in_viewport_margin(win_pos):
                                handle.startSystemMove()
                                return True
                        if event.modifiers() & Qt.KeyboardModifier.AltModifier:
                            handle.startSystemMove()
                            return True
        return super().eventFilter(obj, event)

    def toggle_frameless(self) -> None:
        self.is_frameless = not self.is_frameless
        geom = self.geometry()
        self.setWindowFlag(Qt.WindowType.FramelessWindowHint, self.is_frameless)
        self.setGeometry(geom)
        self.show()
        self.update_telemetry()

    # ------------------------------------------------------------------
    # Mail Data Operations & Sandboxed HTML / Picture Controls
    # ------------------------------------------------------------------
    def _render_active_html(self) -> None:
        if not self.active_message or not self.active_message.html_body:
            self.read_html.clear()
            return
        self.read_html.set_active_message(
            self.active_message.id, allow_remote=self.remote_images_allowed
        )
        wrapped = wrap_themed_html(
            self.active_message.html_body,
            self.theme.palette,
            self.theme.state.active_family,
            self.theme.state.mono_family,
            self.theme.state.font_size_pt,
        )
        self.read_html.setHtml(wrapped)

    def toggle_html_view(self) -> None:
        """Toggle between Plain Text and Sandboxed Rich HTML view (Ctrl+Shift+H)."""
        if self.right_stack.currentWidget() != self.reading_page or not self.active_message:
            return
        if not self.active_message.html_body:
            self.sync_status = "plain text only"
            self.update_telemetry()
            return

        if self.reader_stack.currentWidget() == self.read_html:
            self.prefer_html = False
            self.reader_stack.setCurrentWidget(self.read_body)
            self.sync_status = "plain view"
        else:
            self.prefer_html = True
            self._render_active_html()
            self.reader_stack.setCurrentWidget(self.read_html)
            self.sync_status = "html view"

        if self.find_bar.isVisible() and self.find_bar.search_input.text():
            self._highlight_active_editor(self.find_bar.search_input.text())
        self.update_telemetry()

    def toggle_remote_images(self) -> None:
        """Load or block remote http/https pictures for the active HTML email (Ctrl+Shift+P)."""
        if self.right_stack.currentWidget() != self.reading_page or not self.active_message:
            return
        if not self.active_message.html_body:
            self.sync_status = "plain text only"
            self.update_telemetry()
            return

        self.remote_images_allowed = not self.remote_images_allowed
        self.prefer_html = True
        self.read_html.set_remote_images_allowed(self.remote_images_allowed)
        self._render_active_html()
        self.reader_stack.setCurrentWidget(self.read_html)
        self.sync_status = (
            "images loaded" if self.remote_images_allowed else "images blocked"
        )
        if self.find_bar.isVisible() and self.find_bar.search_input.text():
            self._highlight_active_editor(self.find_bar.search_input.text())
        self.update_telemetry()

    def resync_clear_cache(self) -> None:
        """Clear cached messages while keeping account settings, then resync full HTML bodies."""
        self.db.clear_cached_messages()
        self.read_html.clear_session_cache()
        self.sync_status = "cache cleared"
        self.refresh_message_list(select_first=True)
        self.trigger_sync()

    def refresh_message_list(self, select_first: bool = False) -> None:
        prev_id = self.active_message.id if self.active_message else None
        self.current_messages = self.db.list_messages(
            self.current_folder, self.current_query
        )

        self.message_list.blockSignals(True)
        try:
            self.message_list.clear()
            target_row = -1
            for idx, msg in enumerate(self.current_messages):
                item = QListWidgetItem()
                item.setData(Qt.ItemDataRole.UserRole, msg)
                self.message_list.addItem(item)
                if prev_id is not None and msg.id == prev_id:
                    target_row = idx

            if self.current_messages:
                if target_row == -1 and select_first:
                    target_row = 0
                elif target_row == -1:
                    target_row = 0
                self.message_list.setCurrentRow(target_row)
        finally:
            self.message_list.blockSignals(False)

        if self.current_messages:
            self._display_message(self.current_messages[target_row], mark_read=False)
        else:
            self.active_message = None
            self.remote_images_allowed = False
            self.read_subject.setText(f"{self.current_folder} is empty")
            self.read_meta.setText(
                "No messages match the current view. Press c to compose or Ctrl+R to sync."
            )
            self.read_attachments.setVisible(False)
            self.read_body.clear()
            self.read_html.set_active_message(None, allow_remote=False)
            self.read_html.clear()
            self.reader_stack.setCurrentWidget(self.read_body)

        self.update_telemetry()

    def _on_message_selected(self, row: int) -> None:
        if 0 <= row < len(self.current_messages):
            msg = self.current_messages[row]
            self._display_message(msg, mark_read=True)
            if self.right_stack.currentWidget() != self.reading_page:
                self.right_stack.setCurrentWidget(self.reading_page)

    def _display_message(self, msg: MailMessage, mark_read: bool = True) -> None:
        changed = self.active_message is None or self.active_message.id != msg.id
        self.active_message = msg
        if changed:
            self.remote_images_allowed = False

        if mark_read and not msg.is_read:
            msg.is_read = True
            ref = self.db.set_read(msg.id, True)
            if ref:
                self.mail_client.update_flag(ref[0], ref[1], r"\Seen", True)
            self.message_list.viewport().update()

        self.read_subject.setText(msg.subject)
        meta_parts = [f"{msg.sender} <{msg.sender_email}>"]
        if msg.recipients:
            meta_parts.append(f"to {msg.recipients}")
        if msg.cc:
            meta_parts.append(f"cc {msg.cc}")
        meta_parts.append(msg.date_display)
        self.read_meta.setText("  ·  ".join(meta_parts))

        visible_attachments = [a for a in msg.attachments if not a.content_id]
        if visible_attachments:
            att_summary = "  ·  ".join(
                f"{a.filename} ({max(1, a.size_bytes // 1024)} KB)"
                for a in visible_attachments
            )
            self.read_attachments.setText(f"{att_summary}  ·  Ctrl+Shift+A")
            self.read_attachments.setVisible(True)
        else:
            self.read_attachments.setVisible(False)

        self.read_body.setPlainText(msg.body)
        self.read_html.set_active_message(
            msg.id, allow_remote=self.remote_images_allowed
        )
        if msg.html_body and self.prefer_html:
            self._render_active_html()
            self.reader_stack.setCurrentWidget(self.read_html)
        else:
            self.read_html.clear()
            self.reader_stack.setCurrentWidget(self.read_body)

        if self.find_bar.isVisible() and self.find_bar.search_input.text():
            self._highlight_active_editor(self.find_bar.search_input.text())
        self.update_telemetry()

    def _move_list_selection(self, widget: QListWidget, delta: int) -> None:
        count = widget.count()
        if count == 0:
            return
        row = widget.currentRow()
        next_row = 0 if row < 0 else max(0, min(count - 1, row + delta))
        widget.setCurrentRow(next_row)

    def _move_selection(self, delta: int) -> None:
        self._move_list_selection(self.message_list, delta)

    def switch_folder(self, folder: str) -> None:
        self.current_folder = folder
        self.right_stack.setCurrentWidget(self.reading_page)
        self.refresh_message_list(select_first=True)
        if self.db.load_account_config().imap_host:
            self.trigger_sync()

    def archive_active(self) -> None:
        if not self.active_message:
            return
        ref = self.db.move_to_folder(self.active_message.id, "Archive")
        if ref:
            self.mail_client.move_message(ref[0], ref[1], "Archive")
        self.sync_status = "archived"
        self.refresh_message_list(select_first=True)

    def toggle_read_active(self) -> None:
        if not self.active_message:
            return
        new_state = not self.active_message.is_read
        self.active_message.is_read = new_state
        ref = self.db.set_read(self.active_message.id, new_state)
        if ref:
            self.mail_client.update_flag(ref[0], ref[1], r"\Seen", new_state)
        self.message_list.viewport().update()
        self.update_telemetry()

    def toggle_star_active(self) -> None:
        if not self.active_message:
            return
        new_state = not self.active_message.is_starred
        self.active_message.is_starred = new_state
        ref = self.db.set_starred(self.active_message.id, new_state)
        if ref:
            self.mail_client.update_flag(ref[0], ref[1], r"\Flagged", new_state)
        self.message_list.viewport().update()

    def trash_active(self) -> None:
        if not self.active_message:
            return
        if self.current_folder == "Trash":
            ref = self.db.delete_permanently(self.active_message.id)
            if ref:
                self.mail_client.move_message(ref[0], ref[1], "")
            self.sync_status = "deleted"
        else:
            ref = self.db.move_to_folder(self.active_message.id, "Trash")
            if ref:
                self.mail_client.move_message(ref[0], ref[1], "Trash")
            self.sync_status = "trashed"
        self.refresh_message_list(select_first=True)

    def save_active_attachments(self) -> None:
        """Save binary attachments of the active message to ~/Downloads (Ctrl+Shift+A)."""
        if self.right_stack.currentWidget() != self.reading_page or not self.active_message:
            return
        records = self.db.get_attachments(self.active_message.id)
        if not records:
            self.sync_status = "no attachments"
            self.update_telemetry()
            return

        # Prefer regular file attachments; fall back to inline images if no regular attachments exist
        regular = [att for att in records if not att.content_id]
        to_save = regular if regular else records

        downloads_dir = (Path.home() / "Downloads").resolve()
        downloads_dir.mkdir(parents=True, exist_ok=True)
        saved_names: List[str] = []

        try:
            for att in to_save:
                raw_name = Path(att.filename).name
                safe_name = raw_name if raw_name not in ("", ".", "..") else "attachment.bin"
                dest = (downloads_dir / safe_name).resolve()
                if dest.parent != downloads_dir:
                    dest = downloads_dir / "attachment.bin"
                if dest.exists():
                    stem = dest.stem
                    suffix = dest.suffix
                    counter = 1
                    while dest.exists():
                        dest = downloads_dir / f"{stem}_{counter}{suffix}"
                        counter += 1
                dest.write_bytes(att.payload or b"")
                saved_names.append(dest.name)
        except OSError as exc:
            self.sync_status = f"save failed: {str(exc)[:50]}"
            self.update_telemetry()
            return

        if len(saved_names) == 1:
            self.sync_status = f"saved {saved_names[0]} -> ~/Downloads"
        else:
            self.sync_status = f"saved {len(saved_names)} attachments -> ~/Downloads"
        self.update_telemetry()

    # ------------------------------------------------------------------
    # Compose, Reply, Forward
    # ------------------------------------------------------------------
    def edit_active_draft(self) -> None:
        self.clear_compose_attachments()
        if not self.active_message:
            return
        msg = self.active_message
        self._editing_draft_id = msg.id
        self._reply_in_reply_to = msg.in_reply_to
        self.compose_to.setText(msg.recipients)
        self.compose_cc.setText(msg.cc)
        self.compose_subject.setText("" if msg.subject == "(draft)" else msg.subject)
        self.compose_body.setPlainText(msg.body)
        self.right_stack.setCurrentWidget(self.compose_page)
        self.compose_body.setFocus()
        self.sync_status = "editing draft"
        self.update_telemetry()

    def _handle_attachment_shortcut(self) -> None:
        if self.right_stack.currentWidget() == self.compose_page:
            self.attach_files_to_compose()
        else:
            self.save_active_attachments()

    def _update_compose_attachments_ui(self) -> None:
        if not self._compose_attachments:
            self.compose_attachments_label.clear()
            self.compose_attachments_label.setVisible(False)
            return
        parts: List[str] = []
        for path_str in self._compose_attachments:
            p = Path(path_str)
            try:
                kb = max(1, p.stat().st_size // 1024)
                parts.append(f"{p.name} ({kb} KB)")
            except OSError:
                parts.append(p.name)
        self.compose_attachments_label.setText("attached: " + "  ·  ".join(parts))
        self.compose_attachments_label.setVisible(True)

    def attach_files_to_compose(self) -> None:
        if self.right_stack.currentWidget() != self.compose_page:
            return
        files, _ = QFileDialog.getOpenFileNames(
            self, "Attach files", str(Path.home())
        )
        if not files:
            return
        for f in files:
            if f not in self._compose_attachments:
                self._compose_attachments.append(f)
        self._update_compose_attachments_ui()
        self.sync_status = f"{len(self._compose_attachments)} file(s) attached"
        self.update_telemetry()

    def clear_compose_attachments(self) -> None:
        self._compose_attachments.clear()
        self._update_compose_attachments_ui()
        if self.right_stack.currentWidget() == self.compose_page:
            self.sync_status = "attachments cleared"
            self.update_telemetry()

    def start_compose(self) -> None:
        self._editing_draft_id = None
        self._reply_in_reply_to = ""
        self.clear_compose_attachments()
        self.compose_to.clear()
        self.compose_cc.clear()
        self.compose_subject.clear()
        self.compose_body.clear()
        self.right_stack.setCurrentWidget(self.compose_page)
        self.compose_to.setFocus()
        self.update_telemetry()

    def start_reply(self) -> None:
        self._editing_draft_id = None
        self.clear_compose_attachments()
        if not self.active_message:
            self.start_compose()
            return
        msg = self.active_message
        self._reply_in_reply_to = msg.message_id
        self.compose_to.setText(msg.sender_email)
        self.compose_cc.clear()
        subj = msg.subject if msg.subject.lower().startswith("re:") else f"Re: {msg.subject}"
        self.compose_subject.setText(subj)
        quoted = "\n".join(f"> {line}" for line in msg.body.splitlines()[:25])
        self.compose_body.setPlainText(f"\n\nOn {msg.date_display}, {msg.sender} wrote:\n{quoted}")
        self.right_stack.setCurrentWidget(self.compose_page)
        self.compose_body.setFocus()
        cursor = self.compose_body.textCursor()
        cursor.setPosition(0)
        self.compose_body.setTextCursor(cursor)
        self.update_telemetry()

    def start_forward(self) -> None:
        self._editing_draft_id = None
        self.clear_compose_attachments()
        if not self.active_message:
            self.start_compose()
            return
        msg = self.active_message
        self._reply_in_reply_to = ""
        self.compose_to.clear()
        self.compose_cc.clear()
        subj = msg.subject if msg.subject.lower().startswith("fwd:") else f"Fwd: {msg.subject}"
        self.compose_subject.setText(subj)
        self.compose_body.setPlainText(
            f"\n\n---------- Forwarded message ----------\n"
            f"From: {msg.sender} <{msg.sender_email}>\n"
            f"Date: {msg.date_display}\n"
            f"Subject: {msg.subject}\n\n{msg.body}"
        )
        self.right_stack.setCurrentWidget(self.compose_page)
        self.compose_to.setFocus()
        self.update_telemetry()

    def _send_if_composing(self) -> None:
        if self.right_stack.currentWidget() == self.compose_page:
            self.send_composed_email()

    def _send_or_replace_all(self) -> None:
        if self.find_bar.isVisible() and self.find_bar.replace_input.hasFocus():
            self._on_replace_all(
                self.find_bar.search_input.text(),
                self.find_bar.replace_input.text(),
            )
            return
        self._send_if_composing()

    def _save_draft_if_composing(self) -> None:
        if self.right_stack.currentWidget() == self.compose_page:
            self.save_composed_draft()

    def send_composed_email(self) -> None:
        to_addr = self.compose_to.text().strip()
        if not to_addr:
            self.sync_status = "recipient required"
            self.compose_to.setFocus()
            self.update_telemetry()
            return
        self.sync_status = "sending..."
        self.update_telemetry()
        self.mail_client.send_email(
            to_addr=to_addr,
            cc_addr=self.compose_cc.text().strip(),
            subject=self.compose_subject.text().strip(),
            body=self.compose_body.toPlainText(),
            in_reply_to=self._reply_in_reply_to,
            attachments=list(self._compose_attachments),
        )

    def save_composed_draft(self) -> None:
        cfg = self.db.load_account_config()
        old_draft_id = self._editing_draft_id
        self._editing_draft_id = None
        self.db.save_local_message(
            folder="Drafts",
            sender=cfg.display_name or cfg.email or "you",
            sender_email=cfg.email or "you@localhost",
            recipients=self.compose_to.text().strip(),
            cc=self.compose_cc.text().strip(),
            subject=self.compose_subject.text().strip() or "(draft)",
            body=self.compose_body.toPlainText(),
            is_read=True,
            in_reply_to=self._reply_in_reply_to,
        )
        if old_draft_id is not None:
            self.db.delete_permanently(old_draft_id)
        self.sync_status = "draft saved"
        self.close_overlay_or_compose()
        if self.current_folder == "Drafts":
            self.refresh_message_list(select_first=True)

    def close_overlay_or_compose(self) -> None:
        self._editing_draft_id = None
        self.clear_compose_attachments()
        self.compose_to.clear()
        self.compose_cc.clear()
        self.compose_subject.clear()
        self.compose_body.clear()
        self.acc_password.clear()
        self.right_stack.setCurrentWidget(self.reading_page)
        self.message_list.setFocus()
        self.update_telemetry()

    # ------------------------------------------------------------------
    # Overlays: Folder Switcher, Account Config, Keyboard Reference
    # ------------------------------------------------------------------
    def open_folder_switcher(self) -> None:
        counts = self.db.folder_counts()
        self.folder_list.clear()
        for idx, name in enumerate(DEFAULT_FOLDERS, start=1):
            info = counts.get(name, {"total": 0, "unread": 0})
            label = f"{idx}   {name}   ·   {info['total']} messages"
            if info["unread"] > 0:
                label += f" ({info['unread']} unread)"
            item = QListWidgetItem(label)
            item.setData(Qt.ItemDataRole.UserRole, name)
            self.folder_list.addItem(item)
            if name == self.current_folder:
                self.folder_list.setCurrentItem(item)
        self.right_stack.setCurrentWidget(self.folder_page)
        self.folder_list.setFocus()

    def _on_folder_chosen(self, item: QListWidgetItem) -> None:
        folder = item.data(Qt.ItemDataRole.UserRole)
        if folder:
            self.switch_folder(str(folder))

    def open_account_config(self) -> None:
        cfg = self.db.load_account_config()
        self.acc_name.setText(cfg.display_name)
        self.acc_email.setText(cfg.email)
        self.acc_imap_host.setText(cfg.imap_host)
        self.acc_imap_port.setText(str(cfg.imap_port))
        self.acc_smtp_host.setText(cfg.smtp_host)
        self.acc_smtp_port.setText(str(cfg.smtp_port))
        self.acc_starttls.setChecked(cfg.smtp_starttls)
        self.acc_password.clear()
        self.right_stack.setCurrentWidget(self.account_page)
        self.acc_email.setFocus()

    def apply_gmail_preset(self) -> None:
        self.open_account_config()
        self.acc_imap_host.setText("imap.gmail.com")
        self.acc_imap_port.setText("993")
        self.acc_smtp_host.setText("smtp.gmail.com")
        self.acc_smtp_port.setText("465")
        self.acc_starttls.setChecked(False)
        self.acc_email.setFocus()

    def _save_account_settings(self) -> None:
        try:
            imap_port = int(self.acc_imap_port.text().strip() or "993")
            smtp_port = int(self.acc_smtp_port.text().strip() or "465")
        except ValueError:
            self.sync_status = "invalid port"
            self.update_telemetry()
            return

        imap_host = self.acc_imap_host.text().strip() or "imap.gmail.com"
        smtp_host = self.acc_smtp_host.text().strip() or "smtp.gmail.com"
        provider = "gmail" if "gmail.com" in imap_host.lower() else "imap"

        cfg = AccountConfig(
            provider=provider,
            display_name=self.acc_name.text().strip(),
            email=self.acc_email.text().strip(),
            imap_host=imap_host,
            imap_port=imap_port,
            smtp_host=smtp_host,
            smtp_port=smtp_port,
            smtp_starttls=self.acc_starttls.isChecked(),
            username=self.acc_email.text().strip(),
        )
        self.db.save_account_config(cfg)

        pwd = self.acc_password.text()
        self.acc_password.clear()
        if pwd:
            ok, reason = store_password(cfg.email, pwd)
            if not ok:
                self.sync_status = f"keyring error: {reason[:55]}"
                self.update_telemetry()
                return

        self.sync_status = "account saved"
        self.right_stack.setCurrentWidget(self.reading_page)
        self.trigger_sync()

    def toggle_shortcuts_overlay(self) -> None:
        if self.right_stack.currentWidget() == self.shortcuts_page:
            target = self._previous_page or self.reading_page
            self._previous_page = None
            self.right_stack.setCurrentWidget(target)
            if target == self.compose_page:
                self.compose_body.setFocus()
            else:
                self.message_list.setFocus()
        else:
            self._previous_page = self.right_stack.currentWidget()
            self.command_filter.clear()
            self._populate_command_menu("")
            self.right_stack.setCurrentWidget(self.shortcuts_page)
            self.command_filter.setFocus()

    # ------------------------------------------------------------------
    # Find & Replace
    # ------------------------------------------------------------------
    def _active_editor(self) -> Union[SanitizedPlainTextEdit, SandboxedHtmlBrowser]:
        if self.right_stack.currentWidget() == self.compose_page:
            return self.compose_body
        if self.reader_stack.currentWidget() == self.read_html:
            return self.read_html
        return self.read_body

    def _highlight_active_editor(self, query: str) -> int:
        p = self.theme.palette
        return self._active_editor().highlight_matches(
            query, p["match_bg"], p["sel_bg"], p["sel_fg"]
        )

    def _on_find_query_changed(self, query: str) -> None:
        self.current_query = query
        if self.right_stack.currentWidget() != self.compose_page:
            self.refresh_message_list(select_first=True)
        count = self._highlight_active_editor(query)
        self.find_bar.set_match_summary(f"{count} matches" if query else "")

    def _on_find_next(self, query: str) -> None:
        if not query:
            return
        editor = self._active_editor()
        found = editor.find(query)
        if not found:
            cursor = editor.textCursor()
            cursor.movePosition(QTextCursor.MoveOperation.Start)
            editor.setTextCursor(cursor)
            editor.find(query)
        self._highlight_active_editor(query)

    def _on_replace_one(self, query: str, replacement: str) -> None:
        if self.right_stack.currentWidget() != self.compose_page or not query:
            return
        editor = self.compose_body
        cursor = editor.textCursor()
        if cursor.selectedText() == query:
            cursor.insertText(replacement)
        self._on_find_next(query)

    def _on_replace_all(self, query: str, replacement: str) -> None:
        if self.right_stack.currentWidget() != self.compose_page or not query:
            return
        editor = self.compose_body
        text = editor.toPlainText().replace(query, replacement)
        editor.setPlainText(text)
        self._highlight_active_editor(query)

    def _on_find_closed(self) -> None:
        self.current_query = ""
        self.read_body.setExtraSelections([])
        self.read_html.setExtraSelections([])
        self.compose_body.setExtraSelections([])
        self.refresh_message_list(select_first=False)
        self.message_list.setFocus()

    # ------------------------------------------------------------------
    # Design System Shortcuts (Theme, Font, Zoom, Editing, Telemetry)
    # ------------------------------------------------------------------
    def _refresh_reader_styling(self) -> None:
        if (
            self.active_message
            and self.active_message.html_body
            and self.reader_stack.currentWidget() == self.read_html
        ):
            self._render_active_html()

    def toggle_theme(self) -> None:
        self.theme.toggle_theme()
        self.theme.apply(self.app)
        self._refresh_reader_styling()
        self.message_list.viewport().update()
        self.update_telemetry()

    def toggle_font_family(self) -> None:
        self.theme.toggle_font_family()
        self.theme.apply(self.app)
        self._refresh_reader_styling()
        self.message_list.doItemsLayout()
        self.update_telemetry()

    def _adjust_zoom(self, delta: int) -> None:
        self.theme.adjust_font_size(delta)
        self.theme.apply(self.app)
        self._refresh_reader_styling()
        self.message_list.doItemsLayout()
        self.update_telemetry()

    def _reset_zoom(self) -> None:
        self.theme.reset_font_size()
        self.theme.apply(self.app)
        self._refresh_reader_styling()
        self.message_list.doItemsLayout()
        self.update_telemetry()

    def _insert_timestamp(self) -> None:
        if self.right_stack.currentWidget() == self.compose_page:
            self.compose_body.insert_timestamp()

    def _insert_checklist(self) -> None:
        if self.right_stack.currentWidget() == self.compose_page:
            self.compose_body.insert_checklist()

    def _insert_bullet(self) -> None:
        if self.right_stack.currentWidget() == self.compose_page:
            self.compose_body.insert_bullet()

    def _copy_active_body(self) -> None:
        text = self._active_editor().toPlainText()
        cb = self.app.clipboard()
        if cb is not None:
            cb.setText(text)
            self.sync_status = "copied"
            self.update_telemetry()

    def cycle_telemetry_detail(self) -> None:
        self.telemetry_mode_idx = (self.telemetry_mode_idx + 1) % len(
            self.TELEMETRY_MODES
        )
        self.update_telemetry()

    def _on_telemetry_clicked(self, _event) -> None:
        self.cycle_telemetry_detail()

    def update_telemetry(self) -> None:
        unread = self.db.unread_count(self.current_folder)
        mode = self.TELEMETRY_MODES[self.telemetry_mode_idx]
        folder_lower = self.current_folder.lower()

        if mode == "compact":
            text = f"{folder_lower} · {unread} · F1"
        elif mode == "standard":
            text = f"{folder_lower} · {unread} · {self.sync_status} · F1"
        else:
            font_tag = f"{self.theme.state.active_family} {self.theme.state.font_size_pt}pt"
            words = len(self._active_editor().toPlainText().split())
            text = f"{folder_lower} · {unread} · {words}w · {font_tag} · {self.sync_status} · F1"
        self.telemetry_label.setText(text)

    # ------------------------------------------------------------------
    # Sync & Send Callbacks
    # ------------------------------------------------------------------
    def trigger_sync(self) -> None:
        self.mail_client.sync_folder(self.current_folder)

    def _on_sync_started(self, folder: str) -> None:
        self.sync_status = f"syncing {folder.lower()}..."
        self.update_telemetry()

    def _on_sync_finished(self, folder: str, _count: int) -> None:
        self.sync_status = "synced"
        if folder == self.current_folder:
            self.refresh_message_list(select_first=False)
        else:
            self.update_telemetry()

    def _on_sync_failed(self, err: str) -> None:
        self.sync_status = f"sync error: {err}"
        self.update_telemetry()

    def _on_send_finished(self, status: str) -> None:
        old_draft_id = self._editing_draft_id
        self._editing_draft_id = None
        if old_draft_id is not None:
            self.db.delete_permanently(old_draft_id)
        self.sync_status = status
        self.close_overlay_or_compose()
        if self.current_folder in ("Sent", "Drafts"):
            self.refresh_message_list(select_first=True)
        if self.db.load_account_config().imap_host:
            QTimer.singleShot(3500, lambda: self.mail_client.sync_folder("INBOX"))

    def _on_send_failed(self, err: str) -> None:
        self.sync_status = f"send failed: {err}"
        self.update_telemetry()

    # ------------------------------------------------------------------
    # Context-Aware Escape & Instant Memory Wipe (Ctrl+Q)
    # ------------------------------------------------------------------
    def handle_escape(self) -> None:
        if self.find_bar.isVisible():
            self.find_bar.hide_bar()
            return
        if self.right_stack.currentWidget() != self.reading_page:
            self.close_overlay_or_compose()
            return
        self.wipe_and_exit()

    def wipe_and_exit(self) -> None:
        """Clear all in-memory message/compose/credential/image buffers and exit immediately."""
        if self._exiting:
            return
        self._exiting = True
        self.sync_timer.stop()
        self.current_messages.clear()
        self.active_message = None
        self.remote_images_allowed = False
        self._reply_in_reply_to = ""
        self._editing_draft_id = None

        self.message_list.clear()
        self.read_subject.clear()
        self.read_meta.clear()
        self.read_body.clear()
        self.read_html.clear_session_cache()
        self.compose_to.clear()
        self.compose_cc.clear()
        self.compose_subject.clear()
        self.compose_body.clear()
        self.acc_password.clear()
        self.find_bar.search_input.clear()
        self.find_bar.replace_input.clear()

        self.mail_client.shutdown()
        self.db.close()
        self.app.quit()

    def closeEvent(self, event) -> None:
        self.wipe_and_exit()
        event.accept()


def main() -> int:
    # Prefer Wayland on KDE Plasma, seamlessly falling back to X11/xcb
    os.environ.setdefault("QT_QPA_PLATFORM", "wayland;xcb")

    app = QApplication(sys.argv)
    app.setApplicationName("VibeMail")
    app.setApplicationDisplayName("VibeMail")
    app.setDesktopFileName("vibemail")

    window = VibeMailWindow(app)
    window.show()
    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())
