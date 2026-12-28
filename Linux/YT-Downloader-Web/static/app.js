(() => {
  "use strict";

  const MAX_LOG_NODES = 1000;
  const TOKEN_KEY = "ytdlp_web_token";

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
  async function loadFilesList() {
    const target = filesTargetDir || el.pathInput.value.trim();
    el.filesError.classList.add("hidden");
    el.filesList.innerHTML = `<div class="list-empty">Loading…</div>`;
    try {
      const qs = target ? `?path=${encodeURIComponent(target)}` : "";
      const data = await apiFetch(`/api/fs${qs}`);
      el.filesPath.textContent = `${data.path} (${(data.files || []).length} media files)`;
      el.filesList.innerHTML = "";
      if (!data.files || data.files.length === 0) {
        el.filesList.innerHTML = `<div class="list-empty">No media files in this folder yet.</div>`;
        return;
      }
      for (const f of data.files) {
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

        const openLink = document.createElement("a");
        openLink.className = "btn btn-xs";
        openLink.textContent = "Play";
        openLink.href = withTokenParam(`/api/file?path=${encodeURIComponent(f.path)}`);
        openLink.target = "_blank";
        openLink.rel = "noopener";

        const saveLink = document.createElement("a");
        saveLink.className = "btn btn-xs";
        saveLink.textContent = "Save";
        saveLink.href = withTokenParam(`/api/file?path=${encodeURIComponent(f.path)}&download=1`);

        actions.appendChild(openLink);
        actions.appendChild(saveLink);

        row.appendChild(name);
        row.appendChild(meta);
        row.appendChild(actions);
        el.filesList.appendChild(row);
      }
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
      if (!el.modalBrowse.classList.contains("hidden")) closeBrowseModal();
      else if (!el.modalFiles.classList.contains("hidden")) closeFilesModal();
      else if (!el.modalHelp.classList.contains("hidden")) toggleHelpModal();
      else if (!el.plForm.classList.contains("hidden")) closePlaylistForm();
      else if (appState && appState.running) cancelDownload();
      return;
    }

    if (!inInput && !ev.ctrlKey && !ev.altKey && !ev.metaKey) {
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
  updateCheckboxDependencies();
  connectSSE();
})();
