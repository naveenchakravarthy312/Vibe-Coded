(() => {
  "use strict";

  const MAX_LOG_NODES = 1000;
  const TOKEN_KEY = "ytdlp_web_token";
  const DEVICE_ID_KEY = "ytdlp_web_device_id";
  const DEVICE_NAME_KEY = "ytdlp_web_device_name";
  const VOLUME_KEY = "ytdlp_web_volume";
  const PLAYBACK_PUSH_INTERVAL_MS = 6000;

  const $ = (id) => document.getElementById(id);

  const el = {
    // Top bar & tabs
    tabDownload: $("tab-download"),
    tabManage: $("tab-manage"),
    manageCount: $("manage-count"),
    serverInfo: $("server-info"),
    connLabel: $("conn-label"),
    btnHelp: $("btn-help"),
    ffmpegWarn: $("ffmpeg-warn"),
    // Active sync strip on Manage tab
    activeStrip: $("active-strip"),
    stripStatus: $("strip-status"),
    stripPercent: $("strip-percent"),
    btnStripView: $("btn-strip-view"),
    btnStripCancel: $("btn-strip-cancel"),
    // Handoff bar
    handoffBar: $("handoff-bar"),
    handoffText: $("handoff-text"),
    btnHandoffContinue: $("btn-handoff-continue"),
    btnHandoffDismiss: $("btn-handoff-dismiss"),
    // Views
    viewDownload: $("view-download"),
    viewManage: $("view-manage"),
    // Downloader controls
    urlInput: $("url-input"),
    urlError: $("url-error"),
    btnPaste: $("btn-paste"),
    pathInput: $("path-input"),
    btnBrowse: $("btn-browse"),
    btnFiles: $("btn-files"),
    formatSelect: $("format-select"),
    chkPlaylist: $("chk-playlist"),
    chkNumbering: $("chk-numbering"),
    lblNumbering: $("lbl-numbering"),
    chkSync: $("chk-sync"),
    btnAction: $("btn-action"),
    btnWatchCurrent: $("btn-watch-current"),
    btnLogsMobile: $("btn-logs-mobile"),
    metaStrip: $("meta-strip"),
    statusText: $("status-text"),
    progressPercent: $("progress-percent"),
    progressTrack: document.querySelector(".progress-track"),
    progressFill: $("progress-fill"),
    progressMetrics: $("progress-metrics"),
    // Console
    paneLogs: $("pane-logs"),
    consoleCount: $("console-count"),
    chkAutoscroll: $("chk-autoscroll"),
    btnClearLogs: $("btn-clear-logs"),
    console: $("console"),
    // Manage: Settings
    schedStatus: $("sched-status"),
    setAutoSync: $("set-auto-sync"),
    setInterval: $("set-interval"),
    setDefaultFormat: $("set-default-format"),
    setDefaultDir: $("set-default-dir"),
    btnSetDirBrowse: $("btn-set-dir-browse"),
    cookiesStatus: $("cookies-status"),
    setCookiesBrowser: $("set-cookies-browser"),
    setCookiesFile: $("set-cookies-file"),
    cookiesFileInput: $("cookies-file-input"),
    btnCookiesUpload: $("btn-cookies-upload"),
    btnCookiesClear: $("btn-cookies-clear"),
    setDeviceName: $("set-device-name"),
    settingsMsg: $("settings-msg"),
    btnSaveSettings: $("btn-save-settings"),
    btnSyncAll: $("btn-sync-all"),
    // Manage: Playlists
    plTotal: $("pl-total"),
    btnPlToggleForm: $("btn-pl-toggle-form"),
    plForm: $("pl-form"),
    plFormTitle: $("pl-form-title"),
    btnPlFillCurrent: $("btn-pl-fill-current"),
    plEditId: $("pl-edit-id"),
    plName: $("pl-name"),
    plFormat: $("pl-format"),
    plUrl: $("pl-url"),
    plDir: $("pl-dir"),
    btnPlDirBrowse: $("btn-pl-dir-browse"),
    plPrune: $("pl-prune"),
    plEnabled: $("pl-enabled"),
    plFormError: $("pl-form-error"),
    btnPlSave: $("btn-pl-save"),
    btnPlCancel: $("btn-pl-cancel"),
    plList: $("pl-list"),
    // Bottom Audio Player
    playerBar: $("player-bar"),
    audioEl: $("audio-el"),
    playerCur: $("player-cur"),
    playerSeek: $("player-seek"),
    playerDur: $("player-dur"),
    playerTitle: $("player-title"),
    playerSub: $("player-sub"),
    btnPlayerPrev: $("btn-player-prev"),
    btnPlayerToggle: $("btn-player-toggle"),
    btnPlayerNext: $("btn-player-next"),
    btnPlayerShuffle: $("btn-player-shuffle"),
    btnPlayerRepeat: $("btn-player-repeat"),
    playerVol: $("player-vol"),
    btnPlayerQueue: $("btn-player-queue"),
    btnPlayerClose: $("btn-player-close"),
    // Queue modal
    modalQueue: $("modal-queue"),
    queueCount: $("queue-count"),
    queueList: $("queue-list"),
    btnQueueClose: $("btn-queue-close"),
    // Browse modal
    modalBrowse: $("modal-browse"),
    btnBrowseClose: $("btn-browse-close"),
    btnBrowseUp: $("btn-browse-up"),
    browseCurrentPath: $("browse-current-path"),
    mkdirInput: $("mkdir-input"),
    btnMkdir: $("btn-mkdir"),
    browseError: $("browse-error"),
    browseList: $("browse-list"),
    btnBrowseSelect: $("btn-browse-select"),
    // Files modal
    modalFiles: $("modal-files"),
    btnFilesPlayAll: $("btn-files-play-all"),
    btnFilesRefresh: $("btn-files-refresh"),
    btnFilesClose: $("btn-files-close"),
    filesPath: $("files-path"),
    filesError: $("files-error"),
    filesList: $("files-list"),
    // Help modal
    modalHelp: $("modal-help"),
    btnHelpClose: $("btn-help-close"),
    // Auth modal
    modalAuth: $("modal-auth"),
    authTokenInput: $("auth-token-input"),
    authError: $("auth-error"),
    btnAuthSubmit: $("btn-auth-submit"),
  };

  let activeTab = "download";
  let appState = null;
  let hydrated = false;
  let settingsHydrated = false;
  let lastSeenLogSeq = 0;
  let sse = null;
  let reconnectTimer = null;
  let browseTargetInput = el.pathInput;
  let browseState = { path: "", parent: null };
  let filesTargetDir = "";
  let lastListedFiles = [];
  let lastListedDir = "";

  // Playback & Handoff state
  const player = {
    queue: [],
    index: -1,
    playlistDir: "",
    playlistName: "",
    shuffle: false,
    repeat: "all", // off | all | one
    seeking: false,
    pendingSeekSec: null,
    lastPushMs: 0,
    lastLocalUpdateSec: 0,
    remotePlayback: null,
    dismissedRemoteTs: 0,
    suppressPausePush: false,
  };

  function getOrCreateDeviceId() {
    try {
      let id = localStorage.getItem(DEVICE_ID_KEY);
      if (id) return id;
      const rnd = Math.random().toString(36).slice(2, 10) + Date.now().toString(36).slice(-4);
      id = `web-${rnd}`;
      localStorage.setItem(DEVICE_ID_KEY, id);
      return id;
    } catch {
      return `web-${Math.random().toString(36).slice(2, 10)}`;
    }
  }

  function detectDefaultDeviceName() {
    const ua = navigator.userAgent || "";
    const os = /Android/i.test(ua)
      ? "Android"
      : /iPhone|iPad/i.test(ua)
        ? "iOS"
        : /Mac OS X/i.test(ua)
          ? "macOS"
          : /Windows/i.test(ua)
            ? "Windows"
            : /Linux/i.test(ua)
              ? "Linux"
              : "Browser";
    const br = /Edg\//i.test(ua)
      ? "Edge"
      : /Firefox\//i.test(ua)
        ? "Firefox"
        : /Chrome\//i.test(ua)
          ? "Chrome"
          : /Safari\//i.test(ua)
            ? "Safari"
            : "Web";
    return `${os} (${br})`;
  }

  function getDeviceName() {
    try {
      const saved = (localStorage.getItem(DEVICE_NAME_KEY) || "").trim();
      if (saved) return saved;
    } catch {
      // ignore
    }
    return detectDefaultDeviceName();
  }

  function setDeviceName(name) {
    const clean = (name || "").trim();
    try {
      if (clean) localStorage.setItem(DEVICE_NAME_KEY, clean);
      else localStorage.removeItem(DEVICE_NAME_KEY);
    } catch {
      // ignore
    }
  }

  const MY_DEVICE_ID = getOrCreateDeviceId();
  if (el.setDeviceName) {
    el.setDeviceName.value = getDeviceName();
  }

  // Collapse logs by default only on small phone screens
  if (window.matchMedia("(max-width: 639px)").matches) {
    el.paneLogs.classList.add("mobile-collapsed");
  }

  // -------------------------------------------------------------------------
  // Token & Fetch Helpers
  // -------------------------------------------------------------------------
  function getToken() {
    try {
      return localStorage.getItem(TOKEN_KEY) || "";
    } catch {
      return "";
    }
  }

  function setToken(tok) {
    try {
      if (tok) localStorage.setItem(TOKEN_KEY, tok);
      else localStorage.removeItem(TOKEN_KEY);
    } catch {
      // ignore storage errors
    }
  }

  function withTokenParam(url) {
    const tok = getToken();
    if (!tok) return url;
    const sep = url.includes("?") ? "&" : "?";
    return `${url}${sep}token=${encodeURIComponent(tok)}`;
  }

  async function apiFetch(path, options = {}) {
    const headers = Object.assign({}, options.headers || {});
    const tok = getToken();
    if (tok) headers["X-Auth-Token"] = tok;
    if (options.body && !headers["Content-Type"]) {
      headers["Content-Type"] = "application/json";
    }
    const resp = await fetch(path, { ...options, headers });
    if (resp.status === 401) {
      openAuthModal("Enter the server access token.");
      throw new Error("Authentication required");
    }
    const data = await resp.json().catch(() => ({ ok: false, error: `HTTP ${resp.status}` }));
    if (!resp.ok || data.ok === false) {
      throw new Error(data.error || data.message || `HTTP ${resp.status}`);
    }
    return data;
  }

  // -------------------------------------------------------------------------
  // Tabs
  // -------------------------------------------------------------------------
  function switchTab(name) {
    activeTab = name === "manage" ? "manage" : "download";
    const isDl = activeTab === "download";
    el.viewDownload.classList.toggle("hidden", !isDl);
    el.viewManage.classList.toggle("hidden", isDl);
    el.tabDownload.classList.toggle("active", isDl);
    el.tabDownload.setAttribute("aria-selected", String(isDl));
    el.tabManage.classList.toggle("active", !isDl);
    el.tabManage.setAttribute("aria-selected", String(!isDl));
    updateActiveStrip();
  }

  function updateActiveStrip() {
    const running = Boolean(appState && appState.running);
    const show = running && activeTab === "manage";
    el.activeStrip.classList.toggle("hidden", !show);
    if (!show || !appState) return;
    const qNote = appState.queue_remaining > 0 ? ` (+${appState.queue_remaining} queued)` : "";
    const titlePrefix = appState.title ? `${appState.title} — ` : "";
    el.stripStatus.textContent = `${titlePrefix}${appState.status || "Running…"}${qNote}`;
    el.stripPercent.textContent = `${Number(appState.percent || 0).toFixed(1)}%`;
  }

  // -------------------------------------------------------------------------
  // Select Hydration & Checkbox Coupling
  // -------------------------------------------------------------------------
  function fillFormatSelect(selectEl, options, selected) {
    if (!Array.isArray(options) || !options.length) return;
    const prev = selectEl.value;
    if (selectEl.options.length !== options.length) {
      selectEl.innerHTML = "";
      for (const fmt of options) {
        const opt = document.createElement("option");
        opt.value = fmt;
        opt.textContent = fmt;
        selectEl.appendChild(opt);
      }
    }
    if (selected && options.includes(selected)) {
      selectEl.value = selected;
    } else if (prev && options.includes(prev)) {
      selectEl.value = prev;
    }
  }

  function fillCookiesBrowserSelect(options, selected) {
    if (!Array.isArray(options) || !options.length) return;
    const prev = el.setCookiesBrowser.value;
    if (el.setCookiesBrowser.options.length === 0) {
      el.setCookiesBrowser.innerHTML = "";
      for (const item of options) {
        const opt = document.createElement("option");
        opt.value = item.value;
        opt.textContent = item.label;
        el.setCookiesBrowser.appendChild(opt);
      }
    }
    const desired = selected || prev || "none";
    const exists = Array.from(el.setCookiesBrowser.options).some((o) => o.value === desired);
    if (!exists && desired) {
      const opt = document.createElement("option");
      opt.value = desired;
      opt.textContent = desired;
      el.setCookiesBrowser.appendChild(opt);
    }
    el.setCookiesBrowser.value = desired;
  }

  function updateCheckboxDependencies() {
    const pl = el.chkPlaylist.checked;
    const sync = el.chkSync.checked;
    const numEnabled = pl && !sync && !(appState && appState.running);
    el.chkNumbering.disabled = !numEnabled;
    el.lblNumbering.classList.toggle("disabled", !numEnabled);
  }

  function setControlsLocked(running) {
    el.urlInput.disabled = running;
    el.btnPaste.disabled = running;
    el.pathInput.disabled = running;
    el.btnBrowse.disabled = running;
    el.formatSelect.disabled = running;
    el.chkPlaylist.disabled = running;
    el.chkSync.disabled = running;
    updateCheckboxDependencies();

    if (running) {
      el.btnAction.textContent = "Cancel";
      el.btnAction.classList.remove("btn-primary");
      el.btnAction.classList.add("btn-danger");
    } else {
      el.btnAction.textContent = "Download";
      el.btnAction.classList.remove("btn-danger");
      el.btnAction.classList.add("btn-primary");
    }
  }

  function highlightIntervalPresets() {
    const val = String(el.setInterval.value || "");
    document.querySelectorAll(".preset-btn").forEach((btn) => {
      btn.classList.toggle("selected", btn.dataset.mins === val);
    });
  }

  // -------------------------------------------------------------------------
  // State Rendering
  // -------------------------------------------------------------------------
  function applyState(st, isInitialSnapshot) {
    const prevRunning = appState ? appState.running : false;
    appState = st;

    // FFmpeg warning
    if (!st.ffmpeg_ok) {
      el.ffmpegWarn.textContent = st.ffmpeg_msg || "ffmpeg not found on server PATH";
      el.ffmpegWarn.classList.remove("hidden");
    } else {
      el.ffmpegWarn.classList.add("hidden");
    }

    // Populate format selectors
    fillFormatSelect(el.formatSelect, st.format_options, hydrated ? null : st.last_format);
    fillFormatSelect(el.setDefaultFormat, st.format_options, settingsHydrated ? null : st.settings?.default_format);
    fillFormatSelect(el.plFormat, st.format_options, null);
    if (st.cookies_info?.browser_options) {
      fillCookiesBrowserSelect(
        st.cookies_info.browser_options,
        settingsHydrated ? null : (st.settings?.cookies_browser || "none"),
      );
    }

    // Hydrate Downloader inputs once on initial load, or when another client starts a job
    if (!hydrated || isInitialSnapshot || (st.running && !prevRunning)) {
      if (!hydrated || (st.running && !prevRunning)) {
        if (st.last_url) el.urlInput.value = st.last_url;
        if (st.last_output_dir) el.pathInput.value = st.last_output_dir;
        if (st.last_format) el.formatSelect.value = st.last_format;
        el.chkPlaylist.checked = Boolean(st.download_playlist);
        el.chkNumbering.checked = Boolean(st.number_playlist);
        el.chkSync.checked = Boolean(st.sync_mode);
      }
      hydrated = true;
    }

    // Hydrate Management settings once on initial load
    if (st.settings && !settingsHydrated) {
      el.setAutoSync.checked = Boolean(st.settings.auto_sync_enabled);
      el.setInterval.value = String(st.settings.interval_minutes || 60);
      if (st.settings.default_format) el.setDefaultFormat.value = st.settings.default_format;
      if (st.settings.default_dir) el.setDefaultDir.value = st.settings.default_dir;
      el.setCookiesFile.value = st.settings.cookies_file || "";
      highlightIntervalPresets();
      settingsHydrated = true;
    }

    setControlsLocked(Boolean(st.running));

    // Metadata strip
    if (st.title) {
      el.metaStrip.textContent = st.title;
      el.metaStrip.classList.remove("hidden");
    } else {
      el.metaStrip.textContent = "";
      el.metaStrip.classList.add("hidden");
    }

    // Progress & Status
    const pct = Number(st.percent || 0);
    el.progressFill.style.width = `${Math.max(0, Math.min(100, pct))}%`;
    el.progressTrack.setAttribute("aria-valuenow", String(Math.round(pct)));
    el.progressPercent.textContent = `${pct.toFixed(1)}%`;

    const qSuffix = st.queue_remaining > 0 ? ` (+${st.queue_remaining} queued)` : "";
    el.statusText.textContent = `${st.status || "Idle"}${qSuffix}`;
    el.statusText.className = "status-text";
    if (st.status_kind) el.statusText.classList.add(st.status_kind);

    if (st.running) {
      const parts = [];
      if (st.speed && st.speed !== "-- MB/s") parts.push(st.speed);
      if (st.eta && st.eta !== "--:--") parts.push(`ETA ${st.eta}`);
      el.progressMetrics.textContent = parts.join(" · ");
    } else {
      el.progressMetrics.textContent = "";
    }

    // Top bar telemetry
    const jsList = Array.isArray(st.js_runtimes) && st.js_runtimes.length
      ? st.js_runtimes.join("/")
      : "no-js";
    const ffTag = st.ffmpeg_ok ? "ffmpeg" : "no-ffmpeg";
    const ckTag = st.cookies_info?.active ? " · cookies" : "";
    el.serverInfo.textContent = `${ffTag} · ${jsList}${ckTag}`;

    // Schedule status & Watched Playlists
    renderManagementState(st);
    updateActiveStrip();
  }

  function renderManagementState(st) {
    const playlists = Array.isArray(st.managed_playlists) ? st.managed_playlists : [];
    const enabledCount = playlists.filter((p) => p.enabled).length;

    el.plTotal.textContent = `${playlists.length}`;
    if (playlists.length > 0) {
      el.manageCount.textContent = String(playlists.length);
      el.manageCount.classList.remove("hidden");
    } else {
      el.manageCount.classList.add("hidden");
    }

    if (st.settings && st.settings.auto_sync_enabled) {
      if (st.next_auto_sync_at) {
        el.schedStatus.textContent = `Next: ${st.next_auto_sync_at}`;
      } else {
        el.schedStatus.textContent = "Waiting for enabled playlist";
      }
    } else {
      el.schedStatus.textContent = "Paused";
    }

    // Cookies status readout
    const ci = st.cookies_info;
    if (ci) {
      if (ci.mode === "file" && ci.file_exists) {
        el.cookiesStatus.textContent = `${ci.file_name || "cookies.txt"} (${ci.yt_cookie_count} YT)`;
      } else if (ci.file_path && !ci.file_exists) {
        el.cookiesStatus.textContent = "cookies.txt not found";
      } else if (ci.mode === "browser") {
        el.cookiesStatus.textContent = `Browser: ${ci.browser}`;
      } else {
        el.cookiesStatus.textContent = "Not configured";
      }
      el.btnCookiesClear.classList.toggle("hidden", !ci.file_path);
    }

    el.btnSyncAll.disabled = enabledCount === 0;

    el.plList.innerHTML = "";
    if (playlists.length === 0) {
      el.plList.innerHTML = `<div class="pl-empty">No watched playlists yet. Add one above or click "+ Watch" in the Download tab.</div>`;
      return;
    }

    for (const p of playlists) {
      const isSyncing = st.running && st.active_playlist_id === p.id;
      const row = document.createElement("div");
      row.className = "pl-row";
      if (isSyncing) row.classList.add("syncing");
      if (!p.enabled) row.classList.add("disabled-row");

      const main = document.createElement("div");
      main.className = "pl-main";

      const titleLine = document.createElement("div");
      titleLine.className = "pl-title-line";

      const nameEl = document.createElement("span");
      nameEl.className = "pl-name";
      nameEl.textContent = p.name || "Playlist";
      titleLine.appendChild(nameEl);

      if (isSyncing) {
        const tag = document.createElement("span");
        tag.className = "pl-tag active-tag";
        tag.textContent = "syncing";
        titleLine.appendChild(tag);
      } else if (!p.enabled) {
        const tag = document.createElement("span");
        tag.className = "pl-tag";
        tag.textContent = "paused";
        titleLine.appendChild(tag);
      }

      const modeTag = document.createElement("span");
      modeTag.className = "pl-tag";
      modeTag.textContent = p.prune_removed ? "sync + prune" : "missing only";
      titleLine.appendChild(modeTag);

      const detail = document.createElement("div");
      detail.className = "pl-detail";
      detail.textContent = `${p.output_dir} · ${p.format_choice}`;
      detail.title = `${p.url}\n${p.output_dir}`;

      const status = document.createElement("div");
      status.className = "pl-status";
      if (p.last_ok === false) status.classList.add("err");
      if (p.last_synced_at) {
        status.textContent = `${p.last_synced_at} — ${p.last_status || "Synced"}`;
      } else {
        status.textContent = p.last_status || "Not synced yet";
      }

      main.appendChild(titleLine);
      main.appendChild(detail);
      main.appendChild(status);

      const actions = document.createElement("div");
      actions.className = "pl-actions";

      const btnPlay = document.createElement("button");
      btnPlay.type = "button";
      btnPlay.className = "btn btn-primary btn-xs";
      btnPlay.textContent = "Play";
      btnPlay.addEventListener("click", () => playFolder(p.output_dir, 0, p.name || "Playlist"));

      const btnSync = document.createElement("button");
      btnSync.type = "button";
      btnSync.className = "btn btn-xs";
      btnSync.textContent = isSyncing ? "Running" : "Sync";
      btnSync.disabled = isSyncing;
      btnSync.addEventListener("click", () => syncManagedPlaylist(p.id));

      const btnFiles = document.createElement("button");
      btnFiles.type = "button";
      btnFiles.className = "btn btn-xs";
      btnFiles.textContent = "Files";
      btnFiles.addEventListener("click", () => openFilesModal(p.output_dir));

      const btnToggle = document.createElement("button");
      btnToggle.type = "button";
      btnToggle.className = "btn-link";
      btnToggle.textContent = p.enabled ? "Pause" : "Enable";
      btnToggle.addEventListener("click", () => toggleManagedEnabled(p));

      const btnEdit = document.createElement("button");
      btnEdit.type = "button";
      btnEdit.className = "btn-link";
      btnEdit.textContent = "Edit";
      btnEdit.addEventListener("click", () => openPlaylistForm(p));

      const btnDel = document.createElement("button");
      btnDel.type = "button";
      btnDel.className = "btn-link danger";
      btnDel.textContent = "Remove";
      btnDel.addEventListener("click", () => deleteManagedPlaylist(p));

      actions.appendChild(btnPlay);
      actions.appendChild(btnSync);
      actions.appendChild(btnFiles);
      actions.appendChild(btnToggle);
      actions.appendChild(btnEdit);
      actions.appendChild(btnDel);

      row.appendChild(main);
      row.appendChild(actions);
      el.plList.appendChild(row);
    }
  }

  // -------------------------------------------------------------------------
  // Logs
  // -------------------------------------------------------------------------
  function updateConsoleCount() {
    const n = el.console.childElementCount;
    el.consoleCount.textContent = n === 1 ? "1 line" : `${n} lines`;
  }

  function appendLogEntry(entry) {
    if (!entry || typeof entry.seq !== "number") return;
    if (entry.seq <= lastSeenLogSeq) return;
    lastSeenLogSeq = entry.seq;

    const line = document.createElement("div");
    line.className = `log-line log-${entry.level || "info"}`;

    const ts = document.createElement("span");
    ts.className = "log-ts";
    ts.textContent = `[${entry.ts || "--:--:--"}] `;

    const lvl = (entry.level || "info").toUpperCase();
    line.appendChild(ts);
    line.appendChild(document.createTextNode(`[${lvl}] ${entry.text || ""}`));
    el.console.appendChild(line);

    while (el.console.childElementCount > MAX_LOG_NODES) {
      el.console.removeChild(el.console.firstChild);
    }
    updateConsoleCount();

    if (el.chkAutoscroll.checked) {
      el.console.scrollTop = el.console.scrollHeight;
    }
  }

  function clearConsoleDom() {
    el.console.innerHTML = "";
    updateConsoleCount();
  }

  function showUrlError(msg) {
    el.urlError.textContent = msg || "";
    el.urlError.classList.toggle("hidden", !msg);
  }

  function showSettingsMsg(msg, isErr = false) {
    el.settingsMsg.textContent = msg || "";
    el.settingsMsg.classList.toggle("error", isErr);
    el.settingsMsg.classList.toggle("hidden", !msg);
  }

  // -------------------------------------------------------------------------
  // SSE Live Connection
  // -------------------------------------------------------------------------
  function setConnState(state, label) {
    el.connLabel.className = "meta-item meta-conn";
    if (state) el.connLabel.classList.add(state);
    el.connLabel.textContent = label;
  }

  function disconnectSSE() {
    if (reconnectTimer) {
      clearTimeout(reconnectTimer);
      reconnectTimer = null;
    }
    if (sse) {
      sse.close();
      sse = null;
    }
  }

  async function connectSSE() {
    disconnectSSE();
    setConnState("", "connecting");

    try {
      const snap = await apiFetch("/api/state");
      if (snap.state) applyState(snap.state, true);
      if (Array.isArray(snap.logs)) {
        for (const entry of snap.logs) appendLogEntry(entry);
      }
      if (snap.playback) handleRemotePlayback(snap.playback);
    } catch (err) {
      if (String(err.message).includes("Authentication")) {
        setConnState("offline", "auth required");
        return;
      }
      setConnState("offline", "reconnecting");
      reconnectTimer = setTimeout(connectSSE, 3000);
      return;
    }

    sse = new EventSource(withTokenParam("/api/events"));

    sse.addEventListener("open", () => setConnState("online", "online"));

    sse.addEventListener("snapshot", (ev) => {
      try {
        const snap = JSON.parse(ev.data);
        if (snap.state) applyState(snap.state, false);
        if (Array.isArray(snap.logs)) {
          for (const entry of snap.logs) appendLogEntry(entry);
        }
        if (snap.playback) handleRemotePlayback(snap.playback);
        setConnState("online", "online");
      } catch {
        // ignore
      }
    });

    sse.addEventListener("state", (ev) => {
      try {
        applyState(JSON.parse(ev.data), false);
      } catch {
        // ignore
      }
    });

    sse.addEventListener("playback", (ev) => {
      try {
        handleRemotePlayback(JSON.parse(ev.data));
      } catch {
        // ignore
      }
    });

    sse.addEventListener("log", (ev) => {
      try {
        appendLogEntry(JSON.parse(ev.data));
      } catch {
        // ignore
      }
    });

    sse.addEventListener("logs_cleared", () => clearConsoleDom());

    sse.addEventListener("error", () => {
      setConnState("offline", "reconnecting");
      disconnectSSE();
      reconnectTimer = setTimeout(connectSSE, 3000);
    });
  }

  // -------------------------------------------------------------------------
  // Downloader Actions
  // -------------------------------------------------------------------------
  async function startDownload() {
    showUrlError("");
    const url = el.urlInput.value.trim();
    const outputDir = el.pathInput.value.trim();
    const formatChoice = el.formatSelect.value;

    if (!url) {
      showUrlError("Please enter a media or playlist URL.");
      el.urlInput.focus();
      return;
    }
    if (!outputDir) {
      showUrlError("Please enter or browse to a destination folder.");
      el.pathInput.focus();
      return;
    }

    try {
      await apiFetch("/api/download", {
        method: "POST",
        body: JSON.stringify({
          url,
          output_dir: outputDir,
          format_choice: formatChoice,
          download_playlist: el.chkPlaylist.checked,
          number_playlist: el.chkNumbering.checked,
          sync_mode: el.chkSync.checked,
        }),
      });
    } catch (err) {
      showUrlError(err.message || "Failed to start download.");
    }
  }

  async function cancelDownload() {
    try {
      await apiFetch("/api/cancel", { method: "POST", body: "{}" });
    } catch (err) {
      showUrlError(err.message || "Failed to cancel.");
    }
  }

  async function clearLogs() {
    clearConsoleDom();
    try {
      await apiFetch("/api/logs/clear", { method: "POST", body: "{}" });
    } catch {
      // ignore
    }
  }

  function toggleMobileLogs() {
    el.paneLogs.classList.toggle("mobile-collapsed");
    if (!el.paneLogs.classList.contains("mobile-collapsed") && el.chkAutoscroll.checked) {
      el.console.scrollTop = el.console.scrollHeight;
    }
  }

  // -------------------------------------------------------------------------
  // Management Actions
  // -------------------------------------------------------------------------
  async function saveSettings() {
    showSettingsMsg("");
    if (el.setDeviceName) {
      setDeviceName(el.setDeviceName.value);
    }
    try {
      const res = await apiFetch("/api/settings", {
        method: "POST",
        body: JSON.stringify({
          auto_sync_enabled: el.setAutoSync.checked,
          interval_minutes: Number(el.setInterval.value),
          default_format: el.setDefaultFormat.value,
          default_dir: el.setDefaultDir.value.trim(),
          cookies_browser: el.setCookiesBrowser.value || "none",
          cookies_file: el.setCookiesFile.value.trim(),
        }),
      });
      showSettingsMsg(res.message || "Settings saved.");
    } catch (err) {
      showSettingsMsg(err.message || "Could not save settings.", true);
    }
  }

  async function uploadCookiesFile(file) {
    if (!file) return;
    showSettingsMsg("");
    if (file.size > 1.8 * 1024 * 1024) {
      showSettingsMsg("Cookies file is too large (max ~1.8 MB).", true);
      return;
    }
    try {
      const content = await file.text();
      const res = await apiFetch("/api/cookies", {
        method: "POST",
        body: JSON.stringify({ content, filename: file.name || "cookies.txt" }),
      });
      // Sync input box once SSE/state updates
      const snap = await apiFetch("/api/state");
      if (snap.state?.settings?.cookies_file !== undefined) {
        el.setCookiesFile.value = snap.state.settings.cookies_file;
      }
      showSettingsMsg(res.message || "cookies.txt uploaded.");
    } catch (err) {
      showSettingsMsg(err.message || "Failed to upload cookies.txt.", true);
    }
  }

  async function clearCookiesFile() {
    showSettingsMsg("");
    try {
      const res = await apiFetch("/api/cookies/clear", { method: "POST", body: "{}" });
      el.setCookiesFile.value = "";
      showSettingsMsg(res.message || "Cookies file cleared.");
    } catch (err) {
      showSettingsMsg(err.message || "Failed to clear cookies file.", true);
    }
  }

  function openPlaylistForm(existing = null, prefillFromDownloader = false) {
    el.plFormError.classList.add("hidden");
    el.plForm.classList.remove("hidden");

    if (existing) {
      el.plFormTitle.textContent = `Edit Playlist — ${existing.name}`;
      el.plEditId.value = existing.id;
      el.plName.value = existing.name || "";
      el.plUrl.value = existing.url || "";
      el.plDir.value = existing.output_dir || "";
      el.plFormat.value = existing.format_choice || el.setDefaultFormat.value;
      el.plPrune.checked = Boolean(existing.prune_removed);
      el.plEnabled.checked = Boolean(existing.enabled);
    } else if (prefillFromDownloader) {
      el.plFormTitle.textContent = "Add Watched Playlist";
      el.plEditId.value = "";
      const pathVal = el.pathInput.value.trim();
      const baseName = pathVal ? pathVal.replace(/\/+$/, "").split("/").pop() || "" : "";
      el.plName.value = baseName;
      el.plUrl.value = el.urlInput.value.trim();
      el.plDir.value = pathVal || el.setDefaultDir.value.trim();
      el.plFormat.value = el.formatSelect.value || el.setDefaultFormat.value;
      el.plPrune.checked = true;
      el.plEnabled.checked = true;
    } else {
      el.plFormTitle.textContent = "Add Watched Playlist";
      el.plEditId.value = "";
      el.plName.value = "";
      el.plUrl.value = "";
      el.plDir.value = el.setDefaultDir.value.trim() || el.pathInput.value.trim();
      el.plFormat.value = el.setDefaultFormat.value || el.formatSelect.value;
      el.plPrune.checked = true;
      el.plEnabled.checked = true;
    }
    el.plUrl.focus();
  }

  function closePlaylistForm() {
    el.plForm.classList.add("hidden");
    el.plFormError.classList.add("hidden");
  }

  async function savePlaylistForm() {
    el.plFormError.classList.add("hidden");
    const editId = el.plEditId.value.trim();
    const payload = {
      name: el.plName.value.trim(),
      url: el.plUrl.value.trim(),
      output_dir: el.plDir.value.trim(),
      format_choice: el.plFormat.value,
      prune_removed: el.plPrune.checked,
      enabled: el.plEnabled.checked,
    };

    try {
      if (editId) {
        await apiFetch("/api/managed/update", {
          method: "POST",
          body: JSON.stringify({ id: editId, ...payload }),
        });
      } else {
        await apiFetch("/api/managed/add", {
          method: "POST",
          body: JSON.stringify(payload),
        });
      }
      closePlaylistForm();
    } catch (err) {
      el.plFormError.textContent = err.message || "Could not save playlist.";
      el.plFormError.classList.remove("hidden");
    }
  }

  async function toggleManagedEnabled(p) {
    try {
      await apiFetch("/api/managed/update", {
        method: "POST",
        body: JSON.stringify({ id: p.id, enabled: !p.enabled }),
      });
    } catch (err) {
      showSettingsMsg(err.message || "Update failed.", true);
    }
  }

  async function deleteManagedPlaylist(p) {
    try {
      await apiFetch("/api/managed/delete", {
        method: "POST",
        body: JSON.stringify({ id: p.id }),
      });
    } catch (err) {
      showSettingsMsg(err.message || "Delete failed.", true);
    }
  }

  async function syncManagedPlaylist(playlistId) {
    showSettingsMsg("");
    try {
      const res = await apiFetch("/api/managed/sync", {
        method: "POST",
        body: JSON.stringify({ id: playlistId }),
      });
      showSettingsMsg(res.message || "Sync queued.");
    } catch (err) {
      showSettingsMsg(err.message || "Could not start sync.", true);
    }
  }

  async function syncAllManaged() {
    showSettingsMsg("");
    try {
      const res = await apiFetch("/api/managed/sync", {
        method: "POST",
        body: JSON.stringify({ all: true }),
      });
      showSettingsMsg(res.message || "Sync all queued.");
    } catch (err) {
      showSettingsMsg(err.message || "Could not sync playlists.", true);
    }
  }

  // -------------------------------------------------------------------------
  // Server Folder Browser Modal
  // -------------------------------------------------------------------------
  function formatBytes(n) {
    if (!Number.isFinite(n) || n < 0) return "";
    if (n < 1024) return `${n} B`;
    if (n < 1024 * 1024) return `${(n / 1024).toFixed(1)} KB`;
    if (n < 1024 * 1024 * 1024) return `${(n / (1024 * 1024)).toFixed(1)} MB`;
    return `${(n / (1024 * 1024 * 1024)).toFixed(2)} GB`;
  }

  async function loadBrowsePath(targetPath) {
    el.browseError.classList.add("hidden");
    el.browseList.innerHTML = `<div class="list-empty">Loading…</div>`;
    try {
      const qs = targetPath ? `?path=${encodeURIComponent(targetPath)}` : "";
      const data = await apiFetch(`/api/fs${qs}`);
      browseState = { path: data.path, parent: data.parent };
      el.browseCurrentPath.textContent = data.path;
      el.browseCurrentPath.title = data.path;
      el.btnBrowseUp.disabled = !data.parent;

      el.browseList.innerHTML = "";
      if (!data.dirs || data.dirs.length === 0) {
        el.browseList.innerHTML = `<div class="list-empty">No subfolders</div>`;
        return;
      }
      for (const dir of data.dirs) {
        const row = document.createElement("div");
        row.className = "list-row";
        const name = document.createElement("span");
        name.className = "list-row-name";
        name.textContent = `${dir.name}/`;
        row.appendChild(name);
        row.addEventListener("click", () => loadBrowsePath(dir.path));
        el.browseList.appendChild(row);
      }
    } catch (err) {
      el.browseError.textContent = err.message || "Could not read folder.";
      el.browseError.classList.remove("hidden");
      el.browseList.innerHTML = "";
    }
  }

  function openBrowseModal(targetInputEl) {
    browseTargetInput = targetInputEl || el.pathInput;
    el.modalBrowse.classList.remove("hidden");
    el.mkdirInput.value = "";
    loadBrowsePath(browseTargetInput.value.trim());
  }

  function closeBrowseModal() {
    el.modalBrowse.classList.add("hidden");
  }

  async function createSubfolder() {
    const name = el.mkdirInput.value.trim();
    if (!name || !browseState.path) return;
    el.browseError.classList.add("hidden");
    try {
      const created = await apiFetch("/api/fs/mkdir", {
        method: "POST",
        body: JSON.stringify({ parent: browseState.path, name }),
      });
      el.mkdirInput.value = "";
      await loadBrowsePath(created.path);
    } catch (err) {
      el.browseError.textContent = err.message || "Could not create folder.";
      el.browseError.classList.remove("hidden");
    }
  }

  // -------------------------------------------------------------------------
  // Destination Media Files Modal
  // -------------------------------------------------------------------------
  function fileToQueueItem(f) {
    const name = String(f.name || "");
    const title = String(f.title || "").trim() || name.replace(/\.[^.]+$/, "");
    return {
      path: String(f.path || ""),
      name,
      title,
      track_id: String(f.track_id || f.video_id || ""),
      index: typeof f.index === "number" ? f.index : null,
    };
  }

  async function loadFilesList() {
    const target = filesTargetDir || el.pathInput.value.trim();
    el.filesError.classList.add("hidden");
    el.filesList.innerHTML = `<div class="list-empty">Loading…</div>`;
    try {
      const qs = target ? `?path=${encodeURIComponent(target)}` : "";
      const data = await apiFetch(`/api/fs${qs}`);
      lastListedFiles = Array.isArray(data.files) ? data.files : [];
      lastListedDir = String(data.path || target || "");
      el.filesPath.textContent = `${data.path} (${lastListedFiles.length} media files)`;
      el.btnFilesPlayAll.disabled = lastListedFiles.length === 0;
      el.filesList.innerHTML = "";
      if (lastListedFiles.length === 0) {
        el.filesList.innerHTML = `<div class="list-empty">No media files in this folder yet.</div>`;
        return;
      }
      const folderQueue = lastListedFiles.map(fileToQueueItem);
      const folderName = lastListedDir.replace(/\/+$/, "").split("/").pop() || "Playlist";
      lastListedFiles.forEach((f, idx) => {
        const row = document.createElement("div");
        row.className = "list-row";

        const name = document.createElement("span");
        name.className = "list-row-name";
        name.textContent = f.name;
        name.title = f.name;

        const meta = document.createElement("span");
        meta.className = "list-row-meta";
        meta.textContent = formatBytes(f.size);

        const actions = document.createElement("span");
        actions.className = "list-row-actions";

        const playBtn = document.createElement("button");
        playBtn.type = "button";
        playBtn.className = "btn btn-primary btn-xs";
        playBtn.textContent = "Play";
        playBtn.addEventListener("click", () => {
          playQueue(folderQueue, idx, 0, {
            playlistDir: lastListedDir,
            playlistName: folderName,
            autoplay: true,
            takeover: true,
          });
          closeFilesModal();
        });

        const saveLink = document.createElement("a");
        saveLink.className = "btn btn-xs";
        saveLink.textContent = "Save";
        saveLink.href = withTokenParam(`/api/file?path=${encodeURIComponent(f.path)}&download=1`);

        actions.appendChild(playBtn);
        actions.appendChild(saveLink);

        row.appendChild(name);
        row.appendChild(meta);
        row.appendChild(actions);
        el.filesList.appendChild(row);
      });
    } catch (err) {
      el.filesError.textContent = err.message || "Could not list files.";
      el.filesError.classList.remove("hidden");
      el.filesList.innerHTML = "";
    }
  }

  function openFilesModal(dirOverride = "") {
    filesTargetDir = dirOverride || el.pathInput.value.trim();
    el.modalFiles.classList.remove("hidden");
    loadFilesList();
  }

  function closeFilesModal() {
    el.modalFiles.classList.add("hidden");
  }

  // -------------------------------------------------------------------------
  // Audio Player, Media Session API & Cross-Device Playback Handoff
  // -------------------------------------------------------------------------
  function formatTime(sec) {
    if (!Number.isFinite(sec) || sec < 0) return "0:00";
    const total = Math.floor(sec);
    const hrs = Math.floor(total / 3600);
    const mins = Math.floor((total % 3600) / 60);
    const secs = total % 60;
    if (hrs > 0) {
      return `${hrs}:${String(mins).padStart(2, "0")}:${String(secs).padStart(2, "0")}`;
    }
    return `${mins}:${String(secs).padStart(2, "0")}`;
  }

  function currentTrack() {
    if (player.index < 0 || player.index >= player.queue.length) return null;
    return player.queue[player.index];
  }

  function restoreSavedVolume() {
    try {
      const saved = parseFloat(localStorage.getItem(VOLUME_KEY) || "1");
      if (Number.isFinite(saved) && saved >= 0 && saved <= 1) {
        el.audioEl.volume = saved;
        el.playerVol.value = String(saved);
      }
    } catch {
      // ignore
    }
  }

  function updateMediaSessionMetadata() {
    if (!("mediaSession" in navigator)) return;
    const tr = currentTrack();
    if (!tr) {
      navigator.mediaSession.metadata = null;
      navigator.mediaSession.playbackState = "none";
      return;
    }
    try {
      navigator.mediaSession.metadata = new MediaMetadata({
        title: tr.title || tr.name || "Unknown Track",
        artist: player.playlistName || "YT-Downloader",
        album: player.playlistName || "",
        artwork: [
          { src: "/static/icon.png", sizes: "256x256", type: "image/png" },
        ],
      });
    } catch {
      // ignore unsupported MediaMetadata environments
    }
    updateMediaSessionPosition();
  }

  function updateMediaSessionPosition() {
    if (!("mediaSession" in navigator)) return;
    const tr = currentTrack();
    if (!tr) {
      navigator.mediaSession.playbackState = "none";
      return;
    }
    navigator.mediaSession.playbackState = el.audioEl.paused ? "paused" : "playing";
    if (typeof navigator.mediaSession.setPositionState === "function") {
      const dur = Number.isFinite(el.audioEl.duration) && el.audioEl.duration > 0 ? el.audioEl.duration : 0;
      const pos = Number.isFinite(el.audioEl.currentTime) ? el.audioEl.currentTime : 0;
      if (dur > 0) {
        try {
          navigator.mediaSession.setPositionState({
            duration: dur,
            playbackRate: el.audioEl.playbackRate || 1,
            position: Math.max(0, Math.min(dur, pos)),
          });
        } catch {
          // ignore invalid range
        }
      }
    }
  }

  function setupMediaSessionHandlers() {
    if (!("mediaSession" in navigator)) return;
    const safeBind = (action, handler) => {
      try {
        navigator.mediaSession.setActionHandler(action, handler);
      } catch {
        // unsupported action
      }
    };
    safeBind("play", () => togglePlayPause(true));
    safeBind("pause", () => togglePlayPause(false));
    safeBind("previoustrack", () => playPrevTrack());
    safeBind("nexttrack", () => playNextTrack(true));
    safeBind("seekto", (details) => {
      if (details && Number.isFinite(details.seekTime)) {
        seekToSec(details.seekTime);
      }
    });
    safeBind("seekbackward", (details) => {
      const offset = (details && details.seekOffset) || 10;
      seekToSec(Math.max(0, (el.audioEl.currentTime || 0) - offset));
    });
    safeBind("seekforward", (details) => {
      const offset = (details && details.seekOffset) || 10;
      const dur = Number.isFinite(el.audioEl.duration) ? el.audioEl.duration : Infinity;
      seekToSec(Math.min(dur, (el.audioEl.currentTime || 0) + offset));
    });
    safeBind("stop", () => {
      el.audioEl.pause();
      pushPlaybackState({ force: true });
    });
  }

  function renderPlayerUi() {
    const tr = currentTrack();
    if (!tr) {
      el.playerBar.classList.add("hidden");
      return;
    }
    el.playerBar.classList.remove("hidden");
    el.playerTitle.textContent = tr.title || tr.name || "Track";
    el.playerTitle.title = tr.name || tr.title || "";
    const posLabel = `${player.index + 1}/${player.queue.length}`;
    el.playerSub.textContent = player.playlistName ? `${player.playlistName} · ${posLabel}` : posLabel;
    el.btnPlayerToggle.textContent = el.audioEl.paused ? "Play" : "Pause";
    el.btnPlayerShuffle.classList.toggle("toggle-on", player.shuffle);
    el.btnPlayerRepeat.classList.toggle("toggle-on", player.repeat !== "off");
    el.btnPlayerRepeat.textContent =
      player.repeat === "one" ? "Rep: 1" : player.repeat === "all" ? "Rep: All" : "Rep: Off";
    renderQueueModal();
  }

  function updateSeekUi() {
    if (player.seeking) return;
    const cur = Number.isFinite(el.audioEl.currentTime) ? el.audioEl.currentTime : 0;
    const dur = Number.isFinite(el.audioEl.duration) && el.audioEl.duration > 0 ? el.audioEl.duration : 0;
    el.playerCur.textContent = formatTime(cur);
    el.playerDur.textContent = formatTime(dur);
    el.playerSeek.value = dur > 0 ? String(Math.round((cur / dur) * 1000)) : "0";
  }

  function buildPlaybackPayload(opts = {}) {
    const tr = currentTrack();
    if (!tr) return null;
    const cur = Number.isFinite(el.audioEl.currentTime) ? el.audioEl.currentTime : 0;
    const dur = Number.isFinite(el.audioEl.duration) && el.audioEl.duration > 0 ? el.audioEl.duration : 0;
    const payload = {
      device_id: MY_DEVICE_ID,
      device_name: getDeviceName(),
      track_id: tr.track_id || "",
      track_title: tr.title || tr.name || "",
      track_name: tr.name || "",
      track_path: tr.path || "",
      playlist_dir: player.playlistDir || "",
      playlist_name: player.playlistName || "",
      queue_index: player.index,
      position_sec: Number(cur.toFixed(2)),
      duration_sec: Number(dur.toFixed(2)),
      is_playing: typeof opts.isPlaying === "boolean" ? opts.isPlaying : !el.audioEl.paused,
      shuffle: player.shuffle,
      repeat: player.repeat,
      takeover: Boolean(opts.takeover),
      force_persist: Boolean(opts.forcePersist),
    };
    if (opts.includeQueue !== false) {
      payload.queue = player.queue;
    }
    return payload;
  }

  async function pushPlaybackState(opts = {}) {
    const payload = buildPlaybackPayload(opts);
    if (!payload) return;
    const now = Date.now();
    if (!opts.force && !opts.takeover && now - player.lastPushMs < PLAYBACK_PUSH_INTERVAL_MS) {
      return;
    }
    player.lastPushMs = now;
    player.lastLocalUpdateSec = now / 1000;
    try {
      await apiFetch("/api/playback", {
        method: "POST",
        body: JSON.stringify(payload),
      });
    } catch {
      // ignore transient network errors during playback sync
    }
  }

  function beaconPlaybackState() {
    const payload = buildPlaybackPayload({ includeQueue: false, forcePersist: true });
    if (!payload) return;
    const url = withTokenParam("/api/playback");
    try {
      if (typeof navigator.sendBeacon === "function") {
        const blob = new Blob([JSON.stringify(payload)], { type: "application/json" });
        navigator.sendBeacon(url, blob);
      }
    } catch {
      // ignore
    }
  }

  function seekToSec(sec) {
    const dur = Number.isFinite(el.audioEl.duration) && el.audioEl.duration > 0 ? el.audioEl.duration : 0;
    const clamped = dur > 0 ? Math.max(0, Math.min(dur, sec)) : Math.max(0, sec);
    el.audioEl.currentTime = clamped;
    updateSeekUi();
    updateMediaSessionPosition();
    pushPlaybackState({ force: true, includeQueue: false });
  }

  function loadTrackAtIndex(idx, startSec = 0, autoplay = true, takeover = false) {
    if (!player.queue.length) return;
    const safeIdx = ((idx % player.queue.length) + player.queue.length) % player.queue.length;
    player.index = safeIdx;
    const tr = player.queue[safeIdx];
    player.pendingSeekSec = startSec > 0 ? startSec : null;

    const srcUrl = withTokenParam(`/api/file?path=${encodeURIComponent(tr.path)}`);
    el.audioEl.src = srcUrl;
    el.audioEl.load();
    renderPlayerUi();
    updateMediaSessionMetadata();
    hideHandoffBar();

    if (autoplay) {
      const playPromise = el.audioEl.play();
      if (playPromise && typeof playPromise.catch === "function") {
        playPromise.catch(() => {
          renderPlayerUi();
        });
      }
    }
    pushPlaybackState({
      force: true,
      takeover,
      includeQueue: true,
      isPlaying: autoplay,
    });
  }

  function playQueue(queue, startIdx = 0, startSec = 0, opts = {}) {
    if (!Array.isArray(queue) || queue.length === 0) return;
    player.queue = queue.map((q) => ({
      path: String(q.path || ""),
      name: String(q.name || ""),
      title: String(q.title || q.name || ""),
      track_id: String(q.track_id || q.video_id || ""),
      index: typeof q.index === "number" ? q.index : null,
    }));
    player.playlistDir = String(opts.playlistDir || "");
    player.playlistName = String(opts.playlistName || "");
    if (typeof opts.shuffle === "boolean") player.shuffle = opts.shuffle;
    if (opts.repeat && ["off", "all", "one"].includes(opts.repeat)) player.repeat = opts.repeat;
    loadTrackAtIndex(startIdx, startSec, opts.autoplay !== false, Boolean(opts.takeover));
  }

  async function playFolder(dirPath, startIdxOrPath = 0, playlistName = "") {
    if (!dirPath) return;
    try {
      const data = await apiFetch(`/api/fs?path=${encodeURIComponent(dirPath)}`);
      const files = Array.isArray(data.files) ? data.files : [];
      if (files.length === 0) {
        showSettingsMsg("No media files found in that folder yet.", true);
        return;
      }
      const q = files.map(fileToQueueItem);
      let startIdx = 0;
      if (typeof startIdxOrPath === "number") {
        startIdx = Math.max(0, Math.min(q.length - 1, startIdxOrPath));
      } else if (typeof startIdxOrPath === "string" && startIdxOrPath) {
        const found = q.findIndex((item) => item.path === startIdxOrPath);
        if (found >= 0) startIdx = found;
      }
      const name = playlistName || String(data.path || dirPath).replace(/\/+$/, "").split("/").pop() || "Playlist";
      playQueue(q, startIdx, 0, {
        playlistDir: String(data.path || dirPath),
        playlistName: name,
        autoplay: true,
        takeover: true,
      });
    } catch (err) {
      showSettingsMsg(err.message || "Could not load folder for playback.", true);
    }
  }

  function togglePlayPause(forcePlay) {
    if (!currentTrack()) return;
    const shouldPlay = typeof forcePlay === "boolean" ? forcePlay : el.audioEl.paused;
    if (shouldPlay) {
      hideHandoffBar();
      const p = el.audioEl.play();
      if (p && typeof p.catch === "function") p.catch(() => renderPlayerUi());
    } else {
      el.audioEl.pause();
    }
  }

  function playNextTrack(manual = false) {
    if (!player.queue.length) return;
    if (!manual && player.repeat === "one") {
      seekToSec(0);
      togglePlayPause(true);
      return;
    }
    if (player.shuffle && player.queue.length > 1) {
      let next = player.index;
      while (next === player.index) {
        next = Math.floor(Math.random() * player.queue.length);
      }
      loadTrackAtIndex(next, 0, true, false);
      return;
    }
    const nextIdx = player.index + 1;
    if (nextIdx >= player.queue.length) {
      if (player.repeat === "all" || manual) {
        loadTrackAtIndex(0, 0, true, false);
      } else {
        el.audioEl.pause();
        renderPlayerUi();
        pushPlaybackState({ force: true, includeQueue: false, isPlaying: false });
      }
      return;
    }
    loadTrackAtIndex(nextIdx, 0, true, false);
  }

  function playPrevTrack() {
    if (!player.queue.length) return;
    if ((el.audioEl.currentTime || 0) > 3.5) {
      seekToSec(0);
      return;
    }
    const prevIdx = player.index - 1;
    if (prevIdx < 0) {
      loadTrackAtIndex(player.queue.length - 1, 0, true, false);
    } else {
      loadTrackAtIndex(prevIdx, 0, true, false);
    }
  }

  function cycleRepeatMode() {
    const order = ["all", "one", "off"];
    player.repeat = order[(order.indexOf(player.repeat) + 1) % order.length];
    renderPlayerUi();
    pushPlaybackState({ force: true, includeQueue: false });
  }

  function toggleShuffleMode() {
    player.shuffle = !player.shuffle;
    renderPlayerUi();
    pushPlaybackState({ force: true, includeQueue: false });
  }

  function closePlayer() {
    el.audioEl.pause();
    pushPlaybackState({ force: true, includeQueue: false, isPlaying: false });
    el.audioEl.removeAttribute("src");
    el.audioEl.load();
    player.queue = [];
    player.index = -1;
    renderPlayerUi();
    updateMediaSessionMetadata();
  }

  function renderQueueModal() {
    if (el.modalQueue.classList.contains("hidden")) return;
    el.queueCount.textContent = `${player.queue.length}`;
    el.queueList.innerHTML = "";
    if (!player.queue.length) {
      el.queueList.innerHTML = `<div class="list-empty">Queue is empty.</div>`;
      return;
    }
    player.queue.forEach((item, idx) => {
      const row = document.createElement("div");
      row.className = "list-row" + (idx === player.index ? " queue-row-active" : "");
      const num = document.createElement("span");
      num.className = "list-row-meta";
      num.textContent = idx === player.index ? "▶" : String(idx + 1);
      const name = document.createElement("span");
      name.className = "list-row-name";
      name.textContent = item.title || item.name;
      name.title = item.name || item.title;
      row.appendChild(num);
      row.appendChild(name);
      row.addEventListener("click", () => {
        loadTrackAtIndex(idx, 0, true, false);
        closeQueueModal();
      });
      el.queueList.appendChild(row);
    });
  }

  function openQueueModal() {
    el.modalQueue.classList.remove("hidden");
    renderQueueModal();
  }

  function closeQueueModal() {
    el.modalQueue.classList.add("hidden");
  }

  function hideHandoffBar() {
    el.handoffBar.classList.add("hidden");
  }

  function renderHandoffBar() {
    const rp = player.remotePlayback;
    if (!rp || !rp.device_id || rp.device_id === MY_DEVICE_ID) {
      hideHandoffBar();
      return;
    }
    if (!rp.track_path && !rp.track_id) {
      hideHandoffBar();
      return;
    }
    if (rp.updated_at && rp.updated_at <= player.dismissedRemoteTs) {
      hideHandoffBar();
      return;
    }
    if (!el.audioEl.paused && rp.updated_at <= player.lastLocalUpdateSec) {
      hideHandoffBar();
      return;
    }
    const dev = rp.device_name || rp.device_id;
    const title = rp.track_title || rp.track_name || "Track";
    const pos = formatTime(rp.position_sec || 0);
    el.handoffText.textContent = `Continue from ${dev}: ${title} (${pos})`;
    el.handoffText.title = el.handoffText.textContent;
    el.handoffBar.classList.remove("hidden");
  }

  function handleRemotePlayback(pb) {
    if (!pb || typeof pb !== "object") return;
    // Honor remote pause / takeover commands targeted at this device
    if (pb.command === "pause" && pb.command_target_device_id === MY_DEVICE_ID) {
      if (!el.audioEl.paused) {
        player.suppressPausePush = true;
        el.audioEl.pause();
        renderPlayerUi();
        updateMediaSessionPosition();
      }
    } else if (pb.device_id && pb.device_id !== MY_DEVICE_ID && pb.is_playing && !el.audioEl.paused) {
      // Another device actively started playing -> pause locally
      player.suppressPausePush = true;
      el.audioEl.pause();
      renderPlayerUi();
      updateMediaSessionPosition();
    }

    if (pb.device_id && pb.device_id !== MY_DEVICE_ID) {
      player.remotePlayback = pb;
      renderHandoffBar();
    } else if (pb.device_id === MY_DEVICE_ID) {
      hideHandoffBar();
    }
  }

  async function continueFromHandoff() {
    const rp = player.remotePlayback;
    if (!rp) return;
    hideHandoffBar();
    player.dismissedRemoteTs = rp.updated_at || Date.now() / 1000;

    let queue = Array.isArray(rp.queue) ? rp.queue.filter((q) => q && q.path) : [];
    if (!queue.length && rp.playlist_dir) {
      try {
        const data = await apiFetch(`/api/fs?path=${encodeURIComponent(rp.playlist_dir)}`);
        queue = (data.files || []).map(fileToQueueItem);
      } catch {
        // fallback below
      }
    }
    if (!queue.length && rp.track_path) {
      queue = [{
        path: rp.track_path,
        name: rp.track_name || rp.track_path.split("/").pop() || "Track",
        title: rp.track_title || rp.track_name || "Track",
        track_id: rp.track_id || "",
        index: null,
      }];
    }
    if (!queue.length) return;

    let idx = typeof rp.queue_index === "number" ? rp.queue_index : 0;
    if (rp.track_path) {
      const byPath = queue.findIndex((item) => item.path === rp.track_path);
      if (byPath >= 0) idx = byPath;
    } else if (rp.track_id) {
      const byId = queue.findIndex((item) => item.track_id === rp.track_id);
      if (byId >= 0) idx = byId;
    }
    idx = Math.max(0, Math.min(queue.length - 1, idx));

    playQueue(queue, idx, Number(rp.position_sec || 0), {
      playlistDir: rp.playlist_dir || "",
      playlistName: rp.playlist_name || "",
      shuffle: Boolean(rp.shuffle),
      repeat: rp.repeat || "all",
      autoplay: true,
      takeover: true,
    });
  }

  // -------------------------------------------------------------------------
  // Help & Auth Modals
  // -------------------------------------------------------------------------
  function toggleHelpModal() {
    el.modalHelp.classList.toggle("hidden");
  }

  function openAuthModal(msg) {
    el.authError.textContent = msg || "";
    el.authError.classList.toggle("hidden", !msg);
    el.modalAuth.classList.remove("hidden");
    el.authTokenInput.focus();
  }

  async function submitAuthToken() {
    const tok = el.authTokenInput.value.trim();
    if (!tok) return;
    setToken(tok);
    el.modalAuth.classList.add("hidden");
    el.authTokenInput.value = "";
    await connectSSE();
  }

  // -------------------------------------------------------------------------
  // Event Bindings
  // -------------------------------------------------------------------------
  el.tabDownload.addEventListener("click", () => switchTab("download"));
  el.tabManage.addEventListener("click", () => switchTab("manage"));
  el.btnStripView.addEventListener("click", () => switchTab("download"));
  el.btnStripCancel.addEventListener("click", cancelDownload);

  // Handoff bar
  el.btnHandoffContinue.addEventListener("click", continueFromHandoff);
  el.btnHandoffDismiss.addEventListener("click", () => {
    if (player.remotePlayback && player.remotePlayback.updated_at) {
      player.dismissedRemoteTs = player.remotePlayback.updated_at;
    }
    hideHandoffBar();
  });

  // Audio player bindings
  el.btnPlayerToggle.addEventListener("click", () => togglePlayPause());
  el.btnPlayerPrev.addEventListener("click", playPrevTrack);
  el.btnPlayerNext.addEventListener("click", () => playNextTrack(true));
  el.btnPlayerShuffle.addEventListener("click", toggleShuffleMode);
  el.btnPlayerRepeat.addEventListener("click", cycleRepeatMode);
  el.btnPlayerQueue.addEventListener("click", openQueueModal);
  el.btnPlayerClose.addEventListener("click", closePlayer);
  el.btnQueueClose.addEventListener("click", closeQueueModal);
  el.modalQueue.addEventListener("click", (ev) => {
    if (ev.target === el.modalQueue) closeQueueModal();
  });

  el.playerSeek.addEventListener("input", () => {
    player.seeking = true;
    const dur = Number.isFinite(el.audioEl.duration) && el.audioEl.duration > 0 ? el.audioEl.duration : 0;
    const target = (Number(el.playerSeek.value) / 1000) * dur;
    el.playerCur.textContent = formatTime(target);
  });
  el.playerSeek.addEventListener("change", () => {
    player.seeking = false;
    const dur = Number.isFinite(el.audioEl.duration) && el.audioEl.duration > 0 ? el.audioEl.duration : 0;
    if (dur > 0) {
      seekToSec((Number(el.playerSeek.value) / 1000) * dur);
    }
  });
  el.playerVol.addEventListener("input", () => {
    const v = Math.max(0, Math.min(1, Number(el.playerVol.value)));
    el.audioEl.volume = v;
    try {
      localStorage.setItem(VOLUME_KEY, String(v));
    } catch {
      // ignore
    }
  });

  el.audioEl.addEventListener("loadedmetadata", () => {
    if (player.pendingSeekSec !== null && Number.isFinite(el.audioEl.duration) && el.audioEl.duration > 0) {
      const target = Math.max(0, Math.min(el.audioEl.duration - 0.5, player.pendingSeekSec));
      player.pendingSeekSec = null;
      el.audioEl.currentTime = target;
    }
    updateSeekUi();
    updateMediaSessionMetadata();
  });
  el.audioEl.addEventListener("play", () => {
    player.suppressPausePush = false;
    renderPlayerUi();
    updateMediaSessionPosition();
    pushPlaybackState({ force: true, takeover: true, includeQueue: false, isPlaying: true });
  });
  el.audioEl.addEventListener("pause", () => {
    renderPlayerUi();
    updateMediaSessionPosition();
    if (player.suppressPausePush) {
      player.suppressPausePush = false;
      return;
    }
    pushPlaybackState({ force: true, includeQueue: false, isPlaying: false });
  });
  el.audioEl.addEventListener("timeupdate", () => {
    updateSeekUi();
    if (!el.audioEl.paused) {
      const now = Date.now();
      if (now - player.lastPushMs >= PLAYBACK_PUSH_INTERVAL_MS) {
        updateMediaSessionPosition();
        pushPlaybackState({ includeQueue: false, isPlaying: true });
      }
    }
  });
  el.audioEl.addEventListener("ended", () => playNextTrack(false));

  window.addEventListener("pagehide", beaconPlaybackState);
  window.addEventListener("beforeunload", beaconPlaybackState);
  document.addEventListener("visibilitychange", () => {
    if (document.visibilityState === "hidden" && currentTrack()) {
      beaconPlaybackState();
    }
  });

  el.btnAction.addEventListener("click", () => {
    if (appState && appState.running) cancelDownload();
    else startDownload();
  });

  el.btnWatchCurrent.addEventListener("click", () => {
    switchTab("manage");
    openPlaylistForm(null, true);
  });

  el.btnLogsMobile.addEventListener("click", toggleMobileLogs);
  el.btnClearLogs.addEventListener("click", clearLogs);

  el.btnPaste.addEventListener("click", async () => {
    showUrlError("");
    try {
      const text = await navigator.clipboard.readText();
      if (text) {
        el.urlInput.value = text.trim();
        el.urlInput.dispatchEvent(new Event("input"));
      }
    } catch {
      el.urlInput.focus();
      showUrlError("Browser blocked clipboard read — paste directly into the URL field.");
    }
  });

  el.urlInput.addEventListener("input", () => {
    showUrlError("");
    const val = el.urlInput.value;
    if ((val.includes("list=") || val.includes("/playlist")) && !el.chkPlaylist.checked) {
      el.chkPlaylist.checked = true;
      updateCheckboxDependencies();
    }
  });

  el.urlInput.addEventListener("keydown", (ev) => {
    if (ev.key === "Enter" && !(appState && appState.running)) {
      ev.preventDefault();
      startDownload();
    }
  });

  el.chkPlaylist.addEventListener("change", () => {
    if (!el.chkPlaylist.checked && el.chkSync.checked) {
      el.chkSync.checked = false;
    }
    updateCheckboxDependencies();
  });

  el.chkSync.addEventListener("change", () => {
    if (el.chkSync.checked) {
      el.chkPlaylist.checked = true;
      el.chkNumbering.checked = true;
    }
    updateCheckboxDependencies();
  });

  // Manage settings bindings
  el.setInterval.addEventListener("input", highlightIntervalPresets);
  document.querySelectorAll(".preset-btn").forEach((btn) => {
    btn.addEventListener("click", () => {
      el.setInterval.value = btn.dataset.mins || "60";
      highlightIntervalPresets();
    });
  });
  el.btnSetDirBrowse.addEventListener("click", () => openBrowseModal(el.setDefaultDir));
  el.btnCookiesUpload.addEventListener("click", () => {
    el.cookiesFileInput.value = "";
    el.cookiesFileInput.click();
  });
  el.cookiesFileInput.addEventListener("change", () => {
    const f = el.cookiesFileInput.files && el.cookiesFileInput.files[0];
    if (f) uploadCookiesFile(f);
  });
  el.btnCookiesClear.addEventListener("click", clearCookiesFile);
  el.btnSaveSettings.addEventListener("click", saveSettings);
  el.btnSyncAll.addEventListener("click", syncAllManaged);

  // Manage playlist form bindings
  el.btnPlToggleForm.addEventListener("click", () => {
    if (el.plForm.classList.contains("hidden")) openPlaylistForm(null, false);
    else closePlaylistForm();
  });
  el.btnPlFillCurrent.addEventListener("click", () => openPlaylistForm(null, true));
  el.btnPlDirBrowse.addEventListener("click", () => openBrowseModal(el.plDir));
  el.btnPlSave.addEventListener("click", savePlaylistForm);
  el.btnPlCancel.addEventListener("click", closePlaylistForm);

  // Browse modal
  el.btnBrowse.addEventListener("click", () => openBrowseModal(el.pathInput));
  el.btnBrowseClose.addEventListener("click", closeBrowseModal);
  el.btnBrowseUp.addEventListener("click", () => {
    if (browseState.parent) loadBrowsePath(browseState.parent);
  });
  el.btnBrowseSelect.addEventListener("click", () => {
    if (browseState.path && browseTargetInput) {
      browseTargetInput.value = browseState.path;
    }
    closeBrowseModal();
  });
  el.btnMkdir.addEventListener("click", createSubfolder);
  el.mkdirInput.addEventListener("keydown", (ev) => {
    if (ev.key === "Enter") {
      ev.preventDefault();
      createSubfolder();
    }
  });
  el.modalBrowse.addEventListener("click", (ev) => {
    if (ev.target === el.modalBrowse) closeBrowseModal();
  });

  // Files modal
  el.btnFiles.addEventListener("click", () => openFilesModal(""));
  el.btnFilesPlayAll.addEventListener("click", () => {
    if (!lastListedFiles.length) return;
    const folderName = lastListedDir.replace(/\/+$/, "").split("/").pop() || "Playlist";
    playQueue(lastListedFiles.map(fileToQueueItem), 0, 0, {
      playlistDir: lastListedDir,
      playlistName: folderName,
      autoplay: true,
      takeover: true,
    });
    closeFilesModal();
  });
  el.btnFilesRefresh.addEventListener("click", loadFilesList);
  el.btnFilesClose.addEventListener("click", closeFilesModal);
  el.modalFiles.addEventListener("click", (ev) => {
    if (ev.target === el.modalFiles) closeFilesModal();
  });

  // Help modal
  el.btnHelp.addEventListener("click", toggleHelpModal);
  el.btnHelpClose.addEventListener("click", toggleHelpModal);
  el.modalHelp.addEventListener("click", (ev) => {
    if (ev.target === el.modalHelp) toggleHelpModal();
  });

  // Auth modal
  el.btnAuthSubmit.addEventListener("click", submitAuthToken);
  el.authTokenInput.addEventListener("keydown", (ev) => {
    if (ev.key === "Enter") {
      ev.preventDefault();
      submitAuthToken();
    }
  });

  // Global keyboard shortcuts
  document.addEventListener("keydown", (ev) => {
    const tag = (ev.target && ev.target.tagName) || "";
    const inInput = tag === "INPUT" || tag === "SELECT" || tag === "TEXTAREA";

    if (ev.key === "F1") {
      ev.preventDefault();
      toggleHelpModal();
      return;
    }

    if (ev.key === "Escape") {
      if (!el.modalQueue.classList.contains("hidden")) closeQueueModal();
      else if (!el.modalBrowse.classList.contains("hidden")) closeBrowseModal();
      else if (!el.modalFiles.classList.contains("hidden")) closeFilesModal();
      else if (!el.modalHelp.classList.contains("hidden")) toggleHelpModal();
      else if (!el.plForm.classList.contains("hidden")) closePlaylistForm();
      else if (appState && appState.running) cancelDownload();
      return;
    }

    if (!inInput && !ev.ctrlKey && !ev.altKey && !ev.metaKey) {
      if (ev.key === " " && currentTrack()) {
        ev.preventDefault();
        togglePlayPause();
        return;
      }
      if (ev.key === "1") {
        switchTab("download");
        return;
      }
      if (ev.key === "2") {
        switchTab("manage");
        return;
      }
    }

    if (!ev.ctrlKey || ev.altKey || ev.metaKey) return;
    const key = ev.key.toLowerCase();

    if (key === "l") {
      ev.preventDefault();
      toggleMobileLogs();
    } else if (key === "k") {
      ev.preventDefault();
      clearLogs();
    } else if (key === "b" && !(appState && appState.running)) {
      ev.preventDefault();
      openBrowseModal(el.pathInput);
    } else if (key === "o") {
      ev.preventDefault();
      openFilesModal("");
    } else if (key === "p" && !(appState && appState.running)) {
      ev.preventDefault();
      el.chkPlaylist.checked = !el.chkPlaylist.checked;
      el.chkPlaylist.dispatchEvent(new Event("change"));
    } else if (key === "n" && !el.chkNumbering.disabled) {
      ev.preventDefault();
      el.chkNumbering.checked = !el.chkNumbering.checked;
    } else if (key === "s" && !(appState && appState.running)) {
      ev.preventDefault();
      el.chkSync.checked = !el.chkSync.checked;
      el.chkSync.dispatchEvent(new Event("change"));
    }
  });

  // Boot
  restoreSavedVolume();
  setupMediaSessionHandlers();
  updateCheckboxDependencies();
  connectSSE();
})();
