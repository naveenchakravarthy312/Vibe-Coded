/* ProDesk Relay — Zero-framework vanilla JS client */
(() => {
  "use strict";

  const LS_DEVICE = "prodesk_relay_device";
  const LS_TARGET = "prodesk_relay_target";
  const LS_TOKEN = "prodesk_relay_token";
  const LS_NOTIFY = "prodesk_relay_notify";
  const LS_INCLUDE_SHARED = "prodesk_relay_include_shared";
  const SHARED_NAME = "Any / Shared";

  const state = {
    activeTab: "inbox",
    items: [],
    devices: [],
    settings: {
      retention_days: 14,
      done_retention_hours: 24,
      max_upload_mb: 50,
      ytdlp_url: "",
      ytdlp_has_token: false,
    },
    server: {},
    myDevice: localStorage.getItem(LS_DEVICE) || SHARED_NAME,
    targetDevice: localStorage.getItem(LS_TARGET) || SHARED_NAME,
    token: localStorage.getItem(LS_TOKEN) || "",
    notifyEnabled: localStorage.getItem(LS_NOTIFY) === "1",
    includeShared: localStorage.getItem(LS_INCLUDE_SHARED) !== "0",
    showInboxDone: false,
    historyFilter: "all",
    historyQuery: "",
    attachedFile: null,
    attachedPreviewUrl: null,
    sse: null,
    sseBackoffMs: 1000,
    sseTimer: null,
    snapshotLoaded: false,
    sending: false,
    stDays: 1,
    stDate: "",
    stDevice: "",
    stData: null,
    stDebounceTimer: null,
    syncData: null,
    syncDebounceTimer: null,
  };

  // -------------------------------------------------------------------
  // DOM helpers
  // -------------------------------------------------------------------
  const $ = (id) => document.getElementById(id);

  function el(tag, props = {}, children = []) {
    const node = document.createElement(tag);
    for (const [k, v] of Object.entries(props)) {
      if (v === null || v === undefined || v === false) continue;
      if (k === "className") {
        node.className = v;
      } else if (k === "textContent") {
        node.textContent = v;
      } else if (k === "dataset" && typeof v === "object") {
        for (const [dk, dv] of Object.entries(v)) {
          node.dataset[dk] = dv;
        }
      } else if (k.startsWith("on") && typeof v === "function") {
        node.addEventListener(k.slice(2).toLowerCase(), v);
      } else if (k === "disabled" || k === "checked" || k === "selected") {
        node[k] = Boolean(v);
      } else {
        node.setAttribute(k, String(v));
      }
    }
    const list = Array.isArray(children) ? children : [children];
    for (const child of list) {
      if (child === null || child === undefined || child === false) continue;
      if (typeof child === "string" || typeof child === "number") {
        node.appendChild(document.createTextNode(String(child)));
      } else {
        node.appendChild(child);
      }
    }
    return node;
  }

  function safeHttpUrl(raw) {
    if (!raw) return null;
    try {
      const parsed = new URL(String(raw).trim());
      if (parsed.protocol === "http:" || parsed.protocol === "https:") {
        return parsed.href;
      }
    } catch {
      return null;
    }
    return null;
  }

  function withTokenParam(url) {
    if (!state.token) return url;
    const sep = url.includes("?") ? "&" : "?";
    return `${url}${sep}token=${encodeURIComponent(state.token)}`;
  }

  function formatBytes(bytes) {
    const n = Number(bytes) || 0;
    if (n < 1024) return `${n} B`;
    if (n < 1024 * 1024) return `${(n / 1024).toFixed(1)} KB`;
    if (n < 1024 * 1024 * 1024) return `${(n / (1024 * 1024)).toFixed(1)} MB`;
    return `${(n / (1024 * 1024 * 1024)).toFixed(2)} GB`;
  }

  function formatRelativeTime(iso) {
    if (!iso) return "";
    const ts = Date.parse(iso);
    if (Number.isNaN(ts)) return "";
    const diffSec = Math.round((Date.now() - ts) / 1000);
    if (diffSec < 10) return "just now";
    if (diffSec < 60) return `${diffSec}s ago`;
    const diffMin = Math.floor(diffSec / 60);
    if (diffMin < 60) return `${diffMin}m ago`;
    const diffHr = Math.floor(diffMin / 60);
    if (diffHr < 24) return `${diffHr}h ago`;
    const diffDay = Math.floor(diffHr / 24);
    if (diffDay < 14) return `${diffDay}d ago`;
    return new Date(ts).toLocaleDateString();
  }

  function formatExactTime(iso) {
    if (!iso) return "";
    const d = new Date(iso);
    return Number.isNaN(d.getTime()) ? iso : d.toLocaleString();
  }

  function toast(message, kind = "info") {
    const container = $("toast-container");
    const node = el("div", {
      className: `toast ${kind === "ok" ? "ok" : kind === "err" ? "err" : ""}`,
      textContent: message,
    });
    container.appendChild(node);
    setTimeout(() => {
      node.remove();
    }, kind === "err" ? 4500 : 2800);
  }

  async function copyText(text) {
    try {
      if (navigator.clipboard && window.isSecureContext) {
        await navigator.clipboard.writeText(text);
      } else {
        const ta = document.createElement("textarea");
        ta.value = text;
        ta.style.position = "fixed";
        ta.style.opacity = "0";
        document.body.appendChild(ta);
        ta.focus();
        ta.select();
        const ok = document.execCommand("copy");
        ta.remove();
        if (!ok) throw new Error("Copy command rejected");
      }
      toast("Copied to clipboard", "ok");
    } catch {
      toast("Could not copy automatically — select text manually", "err");
    }
  }

  // -------------------------------------------------------------------
  // API & Auth
  // -------------------------------------------------------------------
  async function apiFetch(path, opts = {}) {
    const headers = Object.assign({}, opts.headers || {});
    if (state.token) {
      headers["Authorization"] = `Bearer ${state.token}`;
    }
    const res = await fetch(path, Object.assign({}, opts, { headers }));
    let data = null;
    try {
      data = await res.json();
    } catch {
      data = null;
    }
    if (res.status === 401) {
      showAuthModal(data && data.error ? data.error : "Token required.");
      const err = new Error("Authentication required");
      err.status = 401;
      throw err;
    }
    if (!res.ok) {
      const msg = (data && (data.error || data.message)) || `HTTP ${res.status}`;
      const err = new Error(msg);
      err.status = res.status;
      throw err;
    }
    return data || { ok: true };
  }

  function showAuthModal(msg = "") {
    const errEl = $("auth-error");
    if (msg && state.token) {
      errEl.textContent = msg;
      errEl.classList.remove("hidden");
    } else {
      errEl.classList.add("hidden");
    }
    $("modal-auth").classList.remove("hidden");
    setTimeout(() => $("auth-token-input").focus(), 40);
  }

  function hideAuthModal() {
    $("modal-auth").classList.add("hidden");
    $("auth-error").classList.add("hidden");
  }

  function updateConnLabel(status) {
    const node = $("conn-label");
    node.className = "meta-item meta-conn";
    if (status === "online") {
      node.textContent = "live";
      node.classList.add("online");
    } else if (status === "offline") {
      node.textContent = "offline";
      node.classList.add("offline");
    } else {
      node.textContent = "connecting";
    }
  }

  // -------------------------------------------------------------------
  // SSE Connection
  // -------------------------------------------------------------------
  function connectSSE() {
    if (state.sse) {
      state.sse.close();
      state.sse = null;
    }
    if (state.sseTimer) {
      clearTimeout(state.sseTimer);
      state.sseTimer = null;
    }

    updateConnLabel("connecting");
    const es = new EventSource(withTokenParam("/api/events"));
    state.sse = es;

    es.onopen = () => {
      state.sseBackoffMs = 1000;
      updateConnLabel("online");
    };

    es.addEventListener("snapshot", (ev) => {
      try {
        const data = JSON.parse(ev.data);
        applySnapshot(data);
        hideAuthModal();
      } catch (e) {
        console.error("Bad snapshot", e);
      }
    });

    es.addEventListener("item_created", (ev) => {
      try {
        const data = JSON.parse(ev.data);
        if (data.item) {
          upsertLocalItem(data.item);
          maybeNotifyNewItem(data.item);
        }
        if (Array.isArray(data.devices)) state.devices = data.devices;
        renderAll();
      } catch (e) {
        console.error(e);
      }
    });

    es.addEventListener("item_updated", (ev) => {
      try {
        const data = JSON.parse(ev.data);
        if (data.item) upsertLocalItem(data.item);
        if (Array.isArray(data.devices)) state.devices = data.devices;
        renderAll();
      } catch (e) {
        console.error(e);
      }
    });

    es.addEventListener("item_deleted", (ev) => {
      try {
        const data = JSON.parse(ev.data);
        if (data.id) {
          state.items = state.items.filter((x) => x.id !== data.id);
        }
        if (Array.isArray(data.devices)) state.devices = data.devices;
        renderAll();
      } catch (e) {
        console.error(e);
      }
    });

    es.addEventListener("devices_updated", (ev) => {
      try {
        const data = JSON.parse(ev.data);
        if (Array.isArray(data.devices)) {
          state.devices = data.devices;
          renderDeviceSelectors();
          renderDevicesGrid();
          renderInbox();
        }
      } catch (e) {
        console.error(e);
      }
    });

    es.addEventListener("settings_updated", (ev) => {
      try {
        const data = JSON.parse(ev.data);
        if (data.settings) {
          state.settings = data.settings;
          renderAll();
        }
      } catch (e) {
        console.error(e);
      }
    });

    es.addEventListener("cleanup", () => {
      refreshSnapshot();
    });

    es.addEventListener("screentime_updated", () => {
      if (state.stDebounceTimer) clearTimeout(state.stDebounceTimer);
      state.stDebounceTimer = setTimeout(() => {
        if (state.activeTab === "screentime") {
          fetchScreenTime(true);
        } else {
          state.stData = null;
        }
      }, 600);
    });

    es.addEventListener("sync_updated", () => {
      if (state.syncDebounceTimer) clearTimeout(state.syncDebounceTimer);
      state.syncDebounceTimer = setTimeout(() => {
        if (state.activeTab === "sync") {
          fetchDesktopSync(true);
        } else {
          state.syncData = null;
        }
      }, 300);
    });

    es.onerror = async () => {
      es.close();
      state.sse = null;
      updateConnLabel("offline");

      // Check if error was auth-related (401)
      try {
        const res = await fetch("/api/health");
        const health = await res.json();
        if (health && health.auth_required) {
          const test = await fetch("/api/state", {
            headers: state.token ? { Authorization: `Bearer ${state.token}` } : {},
          });
          if (test.status === 401) {
            showAuthModal("Invalid or missing token.");
            return;
          }
        }
      } catch {
        // Network unreachable; retry with backoff
      }

      const wait = state.sseBackoffMs;
      state.sseBackoffMs = Math.min(15000, Math.round(state.sseBackoffMs * 1.6));
      state.sseTimer = setTimeout(connectSSE, wait);
    };
  }

  async function refreshSnapshot() {
    try {
      const data = await apiFetch("/api/state");
      applySnapshot(data);
    } catch {
      // Handled by apiFetch / SSE reconnect
    }
  }

  function applySnapshot(data) {
    state.items = Array.isArray(data.items) ? data.items : [];
    state.devices = Array.isArray(data.devices) ? data.devices : [];
    if (data.settings) state.settings = data.settings;
    if (data.server) state.server = data.server;
    state.snapshotLoaded = true;
    sortItemsInPlace();
    renderAll();
  }

  function sortItemsInPlace() {
    state.items.sort((a, b) => {
      if (Boolean(a.pinned) !== Boolean(b.pinned)) return a.pinned ? -1 : 1;
      return String(b.created_at || "").localeCompare(String(a.created_at || ""));
    });
  }

  function upsertLocalItem(item) {
    const idx = state.items.findIndex((x) => x.id === item.id);
    if (idx >= 0) {
      state.items[idx] = item;
    } else {
      state.items.unshift(item);
    }
    sortItemsInPlace();
  }

  // -------------------------------------------------------------------
  // Browser Notifications
  // -------------------------------------------------------------------
  function updateNotifyButton() {
    const btn = $("btn-notify");
    const active = state.notifyEnabled && "Notification" in window && Notification.permission === "granted";
    btn.classList.toggle("active", active);
    btn.title = active
      ? "Notifications ON for incoming drops (click to disable)"
      : "Enable browser notifications for incoming drops";
  }

  async function toggleNotifications() {
    if (!("Notification" in window)) {
      toast("Browser notifications are not supported here", "err");
      return;
    }
    if (state.notifyEnabled && Notification.permission === "granted") {
      state.notifyEnabled = false;
      localStorage.setItem(LS_NOTIFY, "0");
      updateNotifyButton();
      toast("Notifications disabled");
      return;
    }
    const perm = Notification.permission === "granted"
      ? "granted"
      : await Notification.requestPermission();
    if (perm === "granted") {
      state.notifyEnabled = true;
      localStorage.setItem(LS_NOTIFY, "1");
      toast("Notifications enabled for this device", "ok");
    } else {
      state.notifyEnabled = false;
      localStorage.setItem(LS_NOTIFY, "0");
      toast("Notification permission denied", "err");
    }
    updateNotifyButton();
  }

  function maybeNotifyNewItem(item) {
    if (!state.snapshotLoaded || !state.notifyEnabled) return;
    if (!("Notification" in window) || Notification.permission !== "granted") return;

    const myName = (state.myDevice || "").toLowerCase();
    const target = (item.target_device || "").toLowerCase();
    const sender = (item.sender_device || "").toLowerCase();
    const isForMe =
      target === myName ||
      (state.includeShared && target === SHARED_NAME.toLowerCase());
    if (!isForMe) return;
    if (sender && myName && sender === myName && myName !== SHARED_NAME.toLowerCase()) return;

    const title = `Relay from ${item.sender_device || "Unknown"}`;
    const body = item.kind === "file"
      ? `File: ${item.file_name}`
      : String(item.content || "").slice(0, 120);
    try {
      new Notification(title, { body, icon: "/static/icon.svg", tag: `relay-${item.id}` });
    } catch {
      // Ignore mobile browser restrictions on new Notification()
    }
  }

  // -------------------------------------------------------------------
  // Rendering
  // -------------------------------------------------------------------
  function renderAll() {
    renderDeviceSelectors();
    renderBadges();
    renderInbox();
    renderHistory();
    renderDevicesGrid();
    updateNotifyButton();
    $("btn-forget-token").classList.toggle("hidden", !state.token);
  }

  function getDeviceNames() {
    return state.devices.map((d) => d.name);
  }

  function renderDeviceSelectors() {
    const names = getDeviceNames();
    const mySel = $("my-device-select");
    const targetSel = $("target-select");

    if (names.length > 0 && !names.some((n) => n.toLowerCase() === state.myDevice.toLowerCase())) {
      state.myDevice = names[0];
    }
    if (names.length > 0 && !names.some((n) => n.toLowerCase() === state.targetDevice.toLowerCase())) {
      state.targetDevice = names[0];
    }

    mySel.replaceChildren(
      ...state.devices.map((d) =>
        el("option", {
          value: d.name,
          textContent: d.name,
          selected: d.name.toLowerCase() === state.myDevice.toLowerCase(),
        })
      )
    );

    targetSel.replaceChildren(
      ...state.devices.map((d) =>
        el("option", {
          value: d.name,
          textContent: d.name,
          selected: d.name.toLowerCase() === state.targetDevice.toLowerCase(),
        })
      )
    );

    if (!$("sender-input").value) {
      $("sender-input").placeholder = state.myDevice || "Unknown";
    }

    // Quick target chips
    const chipRow = $("quick-target-chips");
    chipRow.replaceChildren(
      ...state.devices.map((d) =>
        el("button", {
          type: "button",
          className: `chip ${d.name.toLowerCase() === state.targetDevice.toLowerCase() ? "active" : ""}`,
          textContent: d.name,
          onclick: () => {
            state.targetDevice = d.name;
            localStorage.setItem(LS_TARGET, d.name);
            targetSel.value = d.name;
            renderDeviceSelectors();
          },
        })
      )
    );
  }

  function getInboxItems(includeDoneOverride = null) {
    const myLower = (state.myDevice || SHARED_NAME).toLowerCase();
    const sharedLower = SHARED_NAME.toLowerCase();
    const includeDone = includeDoneOverride !== null ? includeDoneOverride : state.showInboxDone;
    return state.items.filter((item) => {
      if (!includeDone && item.done) return false;
      const t = (item.target_device || "").toLowerCase();
      if (myLower === sharedLower) return true;
      if (t === myLower) return true;
      if (state.includeShared && t === sharedLower) return true;
      return false;
    });
  }

  function renderBadges() {
    const unread = getInboxItems(false).length;
    const badge = $("inbox-badge");
    badge.textContent = String(unread);
    badge.classList.toggle("hidden", unread === 0);
    badge.classList.toggle("has-unread", unread > 0);

    const histCount = $("history-count");
    histCount.textContent = String(state.items.length);
    histCount.classList.toggle("hidden", state.items.length === 0);
  }

  function buildItemCard(item) {
    const classes = ["item-card"];
    if (item.pinned) classes.push("is-pinned");
    if (item.done) classes.push("is-done");

    const headLeft = el("div", { className: "item-meta-left" }, [
      el("span", { className: `kind-badge ${item.kind}`, textContent: item.kind }),
      item.pinned ? el("span", { className: "badge-pin", textContent: "pinned" }) : null,
      item.done ? el("span", { className: "badge-done", textContent: "done" }) : null,
      el("span", { className: "route-meta" }, [
        el("strong", { textContent: item.sender_device || "Unknown" }),
        " → ",
        el("strong", { textContent: item.target_device || SHARED_NAME }),
      ]),
    ]);

    const timeNode = el("span", {
      className: "item-time",
      textContent: formatRelativeTime(item.created_at),
      title: formatExactTime(item.created_at) + (item.expires_at ? ` · expires ${formatExactTime(item.expires_at)}` : " · pinned (no expiry)"),
    });

    const head = el("div", { className: "item-head" }, [headLeft, timeNode]);

    // Body content
    const bodyNodes = [];
    if (item.kind === "url") {
      const safeHref = safeHttpUrl(item.content);
      if (safeHref) {
        bodyNodes.push(
          el("a", {
            className: "item-url",
            href: safeHref,
            target: "_blank",
            rel: "noopener noreferrer",
            textContent: item.content,
          })
        );
      } else {
        bodyNodes.push(el("pre", { className: "item-content", textContent: item.content }));
      }
    } else if (item.kind === "file") {
      const dlUrl = withTokenParam(item.file_url);
      const inlineUrl = withTokenParam(`${item.file_url}?inline=1`);
      const fileRowChildren = [];
      if (item.is_image) {
        fileRowChildren.push(
          el("img", {
            className: "item-thumb",
            src: inlineUrl,
            alt: item.file_name || "Image",
            loading: "lazy",
            onclick: () => openImagePreview(item, inlineUrl, dlUrl),
          })
        );
      }
      fileRowChildren.push(
        el("div", { className: "item-file-info" }, [
          el("span", { className: "item-file-name", textContent: item.file_name || "file" }),
          el("span", {
            className: "item-file-meta",
            textContent: `${formatBytes(item.file_size)} · ${item.file_mime || "application/octet-stream"}`,
          }),
        ])
      );
      bodyNodes.push(el("div", { className: "item-file-row" }, fileRowChildren));
      if (item.content) {
        bodyNodes.push(el("div", { className: "item-caption", textContent: item.content }));
      }
    } else {
      bodyNodes.push(el("pre", { className: "item-content", textContent: item.content }));
    }

    // Actions
    const actions = [];
    if (item.content) {
      actions.push(
        el("button", {
          type: "button",
          className: "btn btn-xs",
          textContent: "Copy",
          onclick: () => copyText(item.content),
        })
      );
    }

    if (item.kind === "url") {
      const safeHref = safeHttpUrl(item.content);
      if (safeHref) {
        actions.push(
          el("a", {
            className: "btn btn-xs",
            href: safeHref,
            target: "_blank",
            rel: "noopener noreferrer",
            textContent: "Open",
          })
        );
      }
      if (item.is_youtube && state.settings.ytdlp_url) {
        actions.push(
          el("button", {
            type: "button",
            className: "btn btn-xs btn-yt",
            textContent: "Send to YT-DLP",
            title: `Send directly to ${state.settings.ytdlp_url}`,
            onclick: (ev) => sendToYtDlp(item.id, ev.currentTarget),
          })
        );
      }
    }

    if (item.kind === "file" && item.has_file) {
      const dlUrl = withTokenParam(item.file_url);
      if (item.is_image) {
        const inlineUrl = withTokenParam(`${item.file_url}?inline=1`);
        actions.push(
          el("button", {
            type: "button",
            className: "btn btn-xs",
            textContent: "Preview",
            onclick: () => openImagePreview(item, inlineUrl, dlUrl),
          })
        );
      }
      actions.push(
        el("a", {
          className: "btn btn-xs btn-ok",
          href: dlUrl,
          download: item.file_name || "",
          textContent: "Download",
        })
      );
    }

    actions.push(
      el("button", {
        type: "button",
        className: `btn btn-xs ${item.done ? "" : "btn-ok"}`,
        textContent: item.done ? "Mark active" : "Done",
        onclick: () => toggleItemDone(item),
      }),
      el("button", {
        type: "button",
        className: "btn btn-xs",
        textContent: item.pinned ? "Unpin" : "Pin",
        onclick: () => toggleItemPin(item),
      }),
      el("span", { className: "spacer" }),
      el("button", {
        type: "button",
        className: "btn btn-xs btn-danger",
        textContent: "Delete",
        onclick: () => deleteItem(item),
      })
    );

    return el("article", { className: classes.join(" "), dataset: { id: item.id } }, [
      head,
      ...bodyNodes,
      el("div", { className: "item-actions" }, actions),
    ]);
  }

  function renderInbox() {
    const heading = $("inbox-heading");
    const subtitle = $("inbox-subtitle");
    const list = $("inbox-list");

    const items = getInboxItems();
    const isAll = (state.myDevice || "").toLowerCase() === SHARED_NAME.toLowerCase();
    heading.textContent = isAll ? "All Active Drops" : `${state.myDevice} Inbox`;
    subtitle.textContent = isAll
      ? `${items.length} item${items.length === 1 ? "" : "s"}`
      : state.includeShared
        ? `Direct + Shared · ${items.length} shown`
        : `Direct only · ${items.length} shown`;

    if (items.length === 0) {
      list.replaceChildren(
        el("div", { className: "empty-state" }, [
          el("strong", { textContent: "Inbox is clear" }),
          "Send a link, note, screenshot, or file from any device on your LAN.",
        ])
      );
      return;
    }

    list.replaceChildren(...items.map(buildItemCard));
  }

  function renderHistory() {
    const list = $("history-list");
    const q = state.historyQuery.trim().toLowerCase();
    const f = state.historyFilter;

    const filtered = state.items.filter((item) => {
      if (f === "active" && item.done) return false;
      if (f === "done" && !item.done) return false;
      if (f === "pinned" && !item.pinned) return false;
      if (f === "url" && item.kind !== "url") return false;
      if (f === "text" && item.kind !== "text") return false;
      if (f === "file" && item.kind !== "file") return false;
      if (q) {
        const hay = `${item.content || ""} ${item.file_name || ""} ${item.sender_device || ""} ${item.target_device || ""}`.toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    });

    if (filtered.length === 0) {
      list.replaceChildren(
        el("div", { className: "empty-state" }, [
          el("strong", { textContent: "No matching items" }),
          q ? "Try clearing your search filter." : "Drop something into Inbox to start your shared history.",
        ])
      );
      return;
    }

    list.replaceChildren(...filtered.map(buildItemCard));
  }

  function renderDevicesGrid() {
    const grid = $("devices-grid");
    if (state.devices.length === 0) {
      grid.replaceChildren(el("div", { className: "empty-state", textContent: "No devices configured." }));
      return;
    }

    grid.replaceChildren(
      ...state.devices.map((d) => {
        let statusClass = "";
        let statusLabel = "no IP";
        if (d.ip) {
          if (d.online === true) {
            statusClass = "online";
            statusLabel = "online";
          } else if (d.online === false) {
            statusClass = "offline";
            statusLabel = "offline";
          } else {
            statusLabel = "unknown";
          }
        }

        const specs = [
          el("div", { className: "device-spec-row" }, [
            el("span", { textContent: "Inbox" }),
            el("span", { textContent: `${d.unread_count || 0} pending` }),
          ]),
        ];
        if (!d.is_shared) {
          specs.push(
            el("div", { className: "device-spec-row" }, [
              el("span", { textContent: "IP" }),
              el("span", { textContent: d.ip || "—" }),
            ]),
            el("div", { className: "device-spec-row" }, [
              el("span", { textContent: "MAC" }),
              el("span", { textContent: d.mac || "—" }),
            ])
          );
          if (d.probe_port > 0) {
            specs.push(
              el("div", { className: "device-spec-row" }, [
                el("span", { textContent: "TCP port" }),
                el("span", { textContent: String(d.probe_port) }),
              ])
            );
          }
        } else {
          specs.push(
            el("div", { className: "device-spec-row" }, [
              el("span", { textContent: "Role" }),
              el("span", { textContent: "Shared broadcast bucket" }),
            ])
          );
        }

        const foot = [
          el("button", {
            type: "button",
            className: "btn btn-xs",
            textContent: "Send",
            onclick: () => {
              state.targetDevice = d.name;
              localStorage.setItem(LS_TARGET, d.name);
              renderDeviceSelectors();
              switchTab("inbox");
              $("composer-input").focus();
            },
          }),
        ];
        if (!d.is_shared && d.can_wake) {
          foot.push(
            el("button", {
              type: "button",
              className: "btn btn-xs btn-ok",
              textContent: "Wake",
              title: `Send Wake-on-LAN packet to ${d.mac}`,
              onclick: (ev) => wakeDevice(d, ev.currentTarget),
            })
          );
        }
        foot.push(el("span", { className: "spacer" }));
        if (!d.is_shared) {
          foot.push(
            el("button", {
              type: "button",
              className: "btn btn-xs",
              textContent: "Edit",
              onclick: () => openDeviceModal(d),
            })
          );
        }

        return el("article", { className: "device-card" }, [
          el("div", { className: "device-card-head" }, [
            el("span", { className: "device-card-name", textContent: d.name }),
            d.is_shared
              ? el("span", { className: "status-dot", textContent: "shared" })
              : el("span", {
                  className: `status-dot ${statusClass}`,
                  textContent: statusLabel,
                  title: d.checked_at ? `Last checked ${formatExactTime(d.checked_at)}` : "Not yet checked",
                }),
          ]),
          el("div", { className: "device-specs" }, specs),
          el("div", { className: "device-card-foot" }, foot),
        ]);
      })
    );
  }

  // -------------------------------------------------------------------
  // Item & Device Actions
  // -------------------------------------------------------------------
  function setAttachedFile(file) {
    clearAttachedFile();
    if (!file) return;
    const maxBytes = (state.settings.max_upload_mb || 50) * 1024 * 1024;
    if (file.size > maxBytes) {
      toast(`File too large (limit ${state.settings.max_upload_mb} MB)`, "err");
      return;
    }
    state.attachedFile = file;
    $("attached-name").textContent = file.name || "pasted-file";
    $("attached-size").textContent = formatBytes(file.size);
    const thumb = $("attached-preview");
    if (file.type && file.type.startsWith("image/")) {
      state.attachedPreviewUrl = URL.createObjectURL(file);
      thumb.src = state.attachedPreviewUrl;
      thumb.classList.remove("hidden");
    } else {
      thumb.classList.add("hidden");
      thumb.removeAttribute("src");
    }
    $("attached-file-bar").classList.remove("hidden");
  }

  function clearAttachedFile() {
    if (state.attachedPreviewUrl) {
      URL.revokeObjectURL(state.attachedPreviewUrl);
      state.attachedPreviewUrl = null;
    }
    state.attachedFile = null;
    $("file-input").value = "";
    $("attached-preview").removeAttribute("src");
    $("attached-preview").classList.add("hidden");
    $("attached-file-bar").classList.add("hidden");
  }

  async function sendDrop() {
    if (state.sending) return;
    const content = $("composer-input").value.trim();
    const file = state.attachedFile;
    if (!content && !file) {
      toast("Paste text, a URL, or attach a file first", "err");
      $("composer-input").focus();
      return;
    }

    const sender = $("sender-input").value.trim() || state.myDevice || "Unknown";
    const target = $("target-select").value || state.targetDevice || SHARED_NAME;
    const pinned = $("chk-pin-new").checked;

    state.sending = true;
    $("btn-send").disabled = true;
    const statusEl = $("composer-status");
    statusEl.textContent = file ? "Uploading…" : "Sending…";
    statusEl.className = "composer-status";

    try {
      let data;
      if (file) {
        const fd = new FormData();
        fd.append("content", content);
        fd.append("sender_device", sender);
        fd.append("target_device", target);
        fd.append("pinned", pinned ? "1" : "0");
        fd.append("file", file, file.name || "upload");
        data = await apiFetch("/api/items", { method: "POST", body: fd });
      } else {
        data = await apiFetch("/api/items", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            content,
            sender_device: sender,
            target_device: target,
            pinned,
          }),
        });
      }

      if (data.item) {
        upsertLocalItem(data.item);
        renderAll();
      }
      $("composer-input").value = "";
      $("chk-pin-new").checked = false;
      clearAttachedFile();
      statusEl.textContent = "";
      statusEl.classList.add("hidden");
      toast(`Sent to ${target}`, "ok");
    } catch (e) {
      statusEl.textContent = e.message || "Send failed";
      statusEl.className = "composer-status err";
      toast(e.message || "Send failed", "err");
    } finally {
      state.sending = false;
      $("btn-send").disabled = false;
    }
  }

  async function toggleItemDone(item) {
    try {
      const data = await apiFetch(`/api/items/${encodeURIComponent(item.id)}/done`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ done: !item.done }),
      });
      if (data.item) upsertLocalItem(data.item);
      renderAll();
    } catch (e) {
      toast(e.message, "err");
    }
  }

  async function toggleItemPin(item) {
    try {
      const data = await apiFetch(`/api/items/${encodeURIComponent(item.id)}/pin`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ pinned: !item.pinned }),
      });
      if (data.item) upsertLocalItem(data.item);
      renderAll();
    } catch (e) {
      toast(e.message, "err");
    }
  }

  async function deleteItem(item) {
    try {
      await apiFetch(`/api/items/${encodeURIComponent(item.id)}`, { method: "DELETE" });
      state.items = state.items.filter((x) => x.id !== item.id);
      renderAll();
      toast("Deleted");
    } catch (e) {
      toast(e.message, "err");
    }
  }

  async function sendToYtDlp(itemId, btn) {
    const orig = btn.textContent;
    btn.disabled = true;
    btn.textContent = "Sending…";
    try {
      const data = await apiFetch(`/api/items/${encodeURIComponent(itemId)}/ytdlp`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: "{}",
      });
      toast(data.message || "Sent to YT-Downloader-Web", "ok");
    } catch (e) {
      toast(e.message, "err");
    } finally {
      btn.disabled = false;
      btn.textContent = orig;
    }
  }

  async function wakeDevice(device, btn) {
    const orig = btn.textContent;
    btn.disabled = true;
    btn.textContent = "Sending…";
    try {
      const data = await apiFetch(`/api/devices/${encodeURIComponent(device.id)}/wake`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: "{}",
      });
      toast(`Magic packet sent to ${data.device_name} (${data.mac})`, "ok");
    } catch (e) {
      toast(e.message, "err");
    } finally {
      btn.disabled = false;
      btn.textContent = orig;
    }
  }

  async function refreshDevicesStatus() {
    const btn = $("btn-refresh-devices");
    btn.disabled = true;
    btn.textContent = "Checking…";
    try {
      const data = await apiFetch("/api/devices?refresh=1");
      if (Array.isArray(data.devices)) {
        state.devices = data.devices;
        renderDevicesGrid();
      }
      toast("Device statuses updated");
    } catch (e) {
      toast(e.message, "err");
    } finally {
      btn.disabled = false;
      btn.textContent = "Refresh status";
    }
  }

  // -------------------------------------------------------------------
  // Modals
  // -------------------------------------------------------------------
  function openDeviceModal(device = null) {
    $("modal-device-title").textContent = device ? `Edit ${device.name}` : "Add device";
    $("dev-id").value = device ? device.id : "";
    $("dev-name").value = device ? device.name : "";
    $("dev-ip").value = device ? device.ip || "" : "";
    $("dev-port").value = device ? String(device.probe_port || 0) : "0";
    $("dev-mac").value = device ? device.mac || "" : "";
    $("dev-broadcast").value = device ? device.broadcast || "255.255.255.255" : "255.255.255.255";
    $("btn-delete-device").classList.toggle("hidden", !device);
    $("modal-device").classList.remove("hidden");
    setTimeout(() => $("dev-name").focus(), 40);
  }

  function openSettingsModal() {
    $("set-retention-days").value = String(state.settings.retention_days || 14);
    $("set-done-hours").value = String(state.settings.done_retention_hours ?? 24);
    $("set-max-upload").value = String(state.settings.max_upload_mb || 50);
    $("set-ytdlp-url").value = state.settings.ytdlp_url || "";
    $("set-ytdlp-token").value = "";
    $("set-ytdlp-token-hint").textContent = state.settings.ytdlp_has_token
      ? "(token saved — enter new value to replace)"
      : "(optional)";
    const meta = [];
    if (state.server.version) meta.push(`v${state.server.version}`);
    if (state.server.hostname) meta.push(state.server.hostname);
    if (state.server.data_dir) meta.push(state.server.data_dir);
    $("settings-server-meta").textContent = meta.join(" · ");
    $("btn-forget-token").classList.toggle("hidden", !state.token);
    $("modal-settings").classList.remove("hidden");
  }

  function openImagePreview(item, inlineUrl, dlUrl) {
    $("modal-image-title").textContent = item.file_name || "Preview";
    $("preview-img").src = inlineUrl;
    $("preview-img").alt = item.file_name || "Preview";
    $("preview-meta").textContent = `${formatBytes(item.file_size)} · ${item.sender_device} → ${item.target_device}`;
    $("preview-download").href = dlUrl;
    $("preview-download").setAttribute("download", item.file_name || "image");
    $("modal-image").classList.remove("hidden");
  }

  function closeModal(id) {
    const node = $(id);
    if (node) node.classList.add("hidden");
    if (id === "modal-image") {
      $("preview-img").removeAttribute("src");
    }
  }

  function closeTopModal() {
    const open = ["modal-image", "modal-device", "modal-settings", "modal-help"];
    for (const id of open) {
      if (!$(id).classList.contains("hidden")) {
        closeModal(id);
        return true;
      }
    }
    return false;
  }

  // -------------------------------------------------------------------
  // Screen Time Dashboard
  // -------------------------------------------------------------------
  const ST_DEV_COLORS = ["#88c0d0", "#98c379", "#d08770", "#ebcb8b", "#b48ead", "#81a1c1"];

  function formatDuration(sec) {
    const total = Math.max(0, Math.round(Number(sec) || 0));
    if (total === 0) return "0m";
    if (total < 60) return "< 1m";
    const h = Math.floor(total / 3600);
    const m = Math.floor((total % 3600) / 60);
    if (h > 0) return `${h}h ${String(m).padStart(2, "0")}m`;
    return `${m}m`;
  }

  function todayLocalIso() {
    const d = new Date();
    const y = d.getFullYear();
    const m = String(d.getMonth() + 1).padStart(2, "0");
    const day = String(d.getDate()).padStart(2, "0");
    return `${y}-${m}-${day}`;
  }

  async function fetchScreenTime(silent = false) {
    if (!state.stDate) {
      state.stDate = todayLocalIso();
      $("st-date-picker").value = state.stDate;
    }
    const qs = new URLSearchParams({
      days: String(state.stDays),
      date: state.stDate,
    });
    if (state.stDevice) qs.set("device", state.stDevice);
    try {
      const data = await apiFetch(`/api/screentime?${qs.toString()}`);
      state.stData = data;
      renderScreenTime();
    } catch (e) {
      if (!silent) toast(e.message || "Failed to load Screen Time", "err");
    }
  }

  function renderScreenTime() {
    const data = state.stData;
    const pills = $("st-device-pills");
    const sumGrid = $("st-summary-grid");
    const chartCard = $("st-chart-card");
    const catCard = $("st-categories-card");
    const appsCard = $("st-apps-card");
    const datePicker = $("st-date-picker");

    datePicker.classList.toggle("hidden", state.stDays !== 1);

    if (!data) {
      sumGrid.replaceChildren(
        el("div", { className: "empty-state", textContent: "Loading screen time…" })
      );
      chartCard.replaceChildren();
      catCard.replaceChildren();
      appsCard.replaceChildren();
      return;
    }

    const devices = Array.isArray(data.devices) ? data.devices : [];
    const totalSec = Number(data.total_seconds) || 0;
    const afkSec = Number(data.afk_seconds) || 0;
    const categories = Array.isArray(data.categories) ? data.categories : [];
    const apps = Array.isArray(data.apps) ? data.apps : [];
    const daily = Array.isArray(data.daily) ? data.daily : [];
    const hourly = Array.isArray(data.hourly) ? data.hourly : [];

    $("st-subtitle").textContent = state.stDays === 1
      ? `${data.date} · no window titles uploaded`
      : `${data.start_date} → ${data.end_date} · no window titles uploaded`;

    // Device filter pills
    const pillNodes = [
      el("button", {
        type: "button",
        className: `chip ${!state.stDevice ? "active" : ""}`,
        textContent: "All Devices",
        onclick: () => {
          state.stDevice = "";
          fetchScreenTime();
        },
      }),
      ...devices.map((d) => {
        const rel = d.last_synced ? formatRelativeTime(d.last_synced) : "never";
        return el("button", {
          type: "button",
          className: `chip ${state.stDevice && state.stDevice.toLowerCase() === d.device_name.toLowerCase() ? "active" : ""}`,
          textContent: `${d.device_name} · ${rel}`,
          title: `Source: ${d.source || "unknown"} · Last synced: ${formatExactTime(d.last_synced)}`,
          onclick: () => {
            state.stDevice = d.device_name;
            fetchScreenTime();
          },
        });
      }),
    ];
    pills.replaceChildren(...pillNodes);

    if (devices.length === 0) {
      sumGrid.replaceChildren(
        el("div", { className: "empty-state" }, [
          el("strong", { textContent: "No screen time data yet" }),
          "Enable screentime_enabled in relay_agent config.json on Linux/macOS or toggle Screen Time sync in the Android app.",
        ])
      );
      chartCard.classList.add("hidden");
      catCard.classList.add("hidden");
      appsCard.classList.add("hidden");
      return;
    }

    chartCard.classList.remove("hidden");
    catCard.classList.remove("hidden");
    appsCard.classList.remove("hidden");

    // Summary cards
    const topCat = categories[0];
    const allDevTotal = devices.reduce((acc, d) => acc + (Number(d.total_seconds) || 0), 0);
    const shareSegs = devices
      .filter((d) => (Number(d.total_seconds) || 0) > 0)
      .map((d, idx) =>
        el("div", {
          className: "st-share-seg",
          style: `width:${((d.total_seconds / Math.max(1, allDevTotal)) * 100).toFixed(2)}%;background:${ST_DEV_COLORS[idx % ST_DEV_COLORS.length]}`,
          title: `${d.device_name}: ${formatDuration(d.total_seconds)}`,
        })
      );
    const shareLegend = devices
      .filter((d) => (Number(d.total_seconds) || 0) > 0)
      .map((d, idx) =>
        el("span", { className: "st-legend-item" }, [
          el("span", { className: "st-dot", style: `background:${ST_DEV_COLORS[idx % ST_DEV_COLORS.length]}` }),
          `${d.device_name} (${formatDuration(d.total_seconds)})`,
        ])
      );

    sumGrid.replaceChildren(
      el("div", { className: "st-card" }, [
        el("span", { className: "st-card-title", textContent: state.stDevice ? `${state.stDevice} Active` : "Total Active" }),
        el("span", { className: "st-big-value", textContent: formatDuration(totalSec) }),
        el("span", { className: "st-sub-value", textContent: `AFK / idle excluded: ${formatDuration(afkSec)}` }),
      ]),
      el("div", { className: "st-card" }, [
        el("span", { className: "st-card-title", textContent: "Top Category" }),
        el("span", { className: "st-big-value", textContent: topCat ? topCat.category : "—" }),
        el("span", {
          className: "st-sub-value",
          textContent: topCat ? `${formatDuration(topCat.seconds)} (${Math.round((topCat.seconds / Math.max(1, totalSec)) * 100)}%)` : "No active usage",
        }),
      ]),
      el("div", { className: "st-card" }, [
        el("span", { className: "st-card-title", textContent: "Device Share" }),
        el("div", { className: "st-share-bar" }, shareSegs),
        el("div", { className: "st-share-legend" }, shareLegend.length ? shareLegend : [el("span", { textContent: "No activity in range" })]),
      ])
    );

    // Trend chart: 24h bars for Today, daily bars for 7d / 30d
    if (state.stDays === 1) {
      const maxH = Math.max(1, ...hourly);
      const cols = hourly.map((sec, hr) => {
        const pct = sec > 0 ? Math.max(4, Math.round((sec / maxH) * 100)) : 0;
        const hideSm = hr % 3 !== 0 ? "hide-sm" : "";
        return el("div", { className: "st-bar-col", title: `${String(hr).padStart(2, "0")}:00 — ${formatDuration(sec)}` }, [
          el("div", { className: "st-bar-track" }, [
            el("div", {
              className: `st-bar-fill ${sec === 0 ? "is-zero" : ""}`,
              style: `height:${pct}%`,
            }),
          ]),
          el("span", { className: `st-bar-label ${hideSm}`, textContent: String(hr).padStart(2, "0") }),
        ]);
      });
      chartCard.replaceChildren(
        el("span", { className: "st-card-title", textContent: `24-Hour Activity (${data.date})` }),
        el("div", { className: "st-chart" }, cols)
      );
    } else {
      const maxD = Math.max(1, ...daily.map((d) => Number(d.total_seconds) || 0));
      const cols = daily.map((d, idx) => {
        const sec = Number(d.total_seconds) || 0;
        const pct = sec > 0 ? Math.max(4, Math.round((sec / maxD) * 100)) : 0;
        const label = d.date.slice(5);
        const showLbl = state.stDays <= 7 || idx % 5 === 0 || idx === daily.length - 1;
        return el("div", { className: "st-bar-col", title: `${d.date} — ${formatDuration(sec)}` }, [
          el("div", { className: "st-bar-track" }, [
            el("div", {
              className: `st-bar-fill ${sec === 0 ? "is-zero" : ""}`,
              style: `height:${pct}%`,
            }),
          ]),
          el("span", { className: `st-bar-label ${showLbl ? "" : "hide-sm"}`, textContent: showLbl ? label : "" }),
        ]);
      });
      chartCard.replaceChildren(
        el("span", { className: "st-card-title", textContent: `Daily Trend (${state.stDays}d)` }),
        el("div", { className: "st-chart" }, cols)
      );
    }

    // Category chips
    catCard.replaceChildren(
      el("span", { className: "st-card-title", textContent: "Categories" }),
      el(
        "div",
        { className: "st-cat-row" },
        categories.length
          ? categories.map((c) =>
              el("span", { className: "st-cat-chip" }, [
                el("span", { className: "st-dot", style: `background:${c.color || "#6C7086"}` }),
                c.category,
                el("span", { className: "muted", textContent: formatDuration(c.seconds) }),
              ])
            )
          : [el("span", { className: "st-sub-value", textContent: "No categories in range." })]
      )
    );

    // Top apps list
    const maxAppSec = apps.length ? Math.max(1, ...apps.map((a) => a.seconds)) : 1;
    appsCard.replaceChildren(
      el("span", { className: "st-card-title", textContent: `Top Apps (${apps.length})` }),
      el(
        "div",
        { className: "st-apps-list" },
        apps.length
          ? apps.map((app) => {
              const pctAll = Math.round((app.seconds / Math.max(1, totalSec)) * 100);
              const pctBar = Math.max(2, Math.round((app.seconds / maxAppSec) * 100));
              const devBadges = Object.entries(app.by_device || {}).map(([dn, ds]) =>
                el("span", { className: "st-dev-badge", textContent: `${dn}: ${formatDuration(ds)}` })
              );
              return el("div", { className: "st-app-row" }, [
                el("div", { className: "st-app-head" }, [
                  el("div", { className: "st-app-name-group" }, [
                    el("span", { className: "st-dot", style: `background:${app.color || "#6C7086"}` }),
                    el("span", { className: "st-app-name", textContent: app.app_name }),
                    el("span", { className: "st-app-cat", textContent: app.category }),
                  ]),
                  el("span", { className: "st-app-dur", textContent: `${formatDuration(app.seconds)} · ${pctAll}%` }),
                ]),
                el("div", { className: "st-app-bar-track" }, [
                  el("div", {
                    className: "st-app-bar-fill",
                    style: `width:${pctBar}%;background:${app.color || "#6C7086"}`,
                  }),
                ]),
                devBadges.length > 1 || !state.stDevice
                  ? el("div", { className: "st-app-devices" }, devBadges)
                  : null,
              ]);
            })
          : [el("span", { className: "st-sub-value", textContent: "No app usage recorded in this range." })]
      )
    );
  }

  // -------------------------------------------------------------------
  // Desktop Sync Tab
  // -------------------------------------------------------------------
  async function fetchDesktopSync(silent = false, forceRefresh = false) {
    try {
      const qs = forceRefresh ? "?refresh=1" : "";
      const data = await apiFetch(`/api/sync/manifest${qs}`);
      state.syncData = data;
      renderDesktopSync();
    } catch (err) {
      if (!silent) showToast(`Sync status failed: ${err.message}`, "error");
    }
  }

  function _syncFileRow(label, entry) {
    if (!entry) {
      return el("div", { className: "sync-row" }, [
        el("span", { className: "sync-row-name", textContent: label }),
        el("span", { className: "sync-row-meta", textContent: "missing" }),
      ]);
    }
    const shortHash = String(entry.sha256 || "").slice(0, 8);
    return el("div", { className: "sync-row" }, [
      el("span", { className: "sync-row-name", textContent: label }),
      el("span", { className: "sync-row-meta", textContent: `${formatBytes(entry.size || 0)} · ${shortHash}` }),
    ]);
  }

  function renderDesktopSync() {
    const sub = $("sync-subtitle");
    const wallCard = $("sync-wallpaper-card");
    const vsCard = $("sync-vscode-card");
    if (!wallCard || !vsCard) return;
    wallCard.replaceChildren();
    vsCard.replaceChildren();

    const data = state.syncData;
    if (!data) {
      sub.textContent = "Loading sync manifest…";
      wallCard.appendChild(el("div", { className: "empty-state", textContent: "Loading…" }));
      vsCard.appendChild(el("div", { className: "empty-state", textContent: "Loading…" }));
      return;
    }

    const revText = `rev ${data.revision || 0}`;
    const updText = data.updated_at ? new Date(data.updated_at).toLocaleString() : "never";
    sub.textContent = data.enabled
      ? `${revText} · updated ${updText}${data.sync_dir_exists ? "" : " · sync folder not found"}`
      : "Disabled on server";

    // Wallpaper card
    wallCard.appendChild(el("div", { className: "sync-card-head" }, [
      el("h3", { className: "sync-card-title", textContent: "Wallpaper" }),
      el("span", { className: "sync-row-meta", textContent: data.wallpaper ? formatBytes(data.wallpaper.size || 0) : "none" }),
    ]));

    if (data.wallpaper && data.wallpaper.path) {
      const tok = state.token ? `&token=${encodeURIComponent(state.token)}` : "";
      const hashParam = encodeURIComponent(String(data.wallpaper.sha256 || "").slice(0, 12));
      const imgUrl = `/api/sync/file/${data.wallpaper.path.split("/").map(encodeURIComponent).join("/")}?v=${hashParam}${tok}`;
      wallCard.appendChild(el("img", {
        className: "sync-wall-preview",
        src: imgUrl,
        alt: data.wallpaper.path,
        loading: "lazy",
      }));
      wallCard.appendChild(_syncFileRow(data.wallpaper.path, data.wallpaper));
    } else {
      wallCard.appendChild(el("div", { className: "empty-state", textContent: "No wallpaper in sync/wallpaper/." }));
    }

    // VS Code card
    const vs = data.vscode || {};
    const snippets = Array.isArray(vs.snippets) ? vs.snippets : [];
    const vsix = Array.isArray(vs.vsix) ? vs.vsix : [];

    vsCard.appendChild(el("div", { className: "sync-card-head" }, [
      el("h3", { className: "sync-card-title", textContent: "VS Code" }),
      el("span", { className: "sync-row-meta", textContent: revText }),
    ]));

    const rows = el("div", { className: "sync-rows" });
    rows.appendChild(_syncFileRow("settings.json", vs.settings));
    rows.appendChild(_syncFileRow("keybindings.json", vs.keybindings));
    rows.appendChild(_syncFileRow("extensions.txt", vs.extensions_list));
    rows.appendChild(el("div", { className: "sync-row" }, [
      el("span", { className: "sync-row-name", textContent: "snippets/" }),
      el("span", { className: "sync-row-meta", textContent: `${snippets.length} file${snippets.length === 1 ? "" : "s"}` }),
    ]));
    rows.appendChild(el("div", { className: "sync-row" }, [
      el("span", { className: "sync-row-name", textContent: "vsix/" }),
      el("span", { className: "sync-row-meta", textContent: `${vsix.length} package${vsix.length === 1 ? "" : "s"}` }),
    ]));
    vsCard.appendChild(rows);

    if (snippets.length > 0 || vsix.length > 0) {
      const chips = el("div", { className: "sync-chip-list" });
      for (const s of snippets) {
        chips.appendChild(el("span", { className: "st-dev-badge", textContent: String(s.path || "").split("/").pop() }));
      }
      for (const v of vsix) {
        chips.appendChild(el("span", { className: "st-dev-badge", textContent: String(v.path || "").split("/").pop() }));
      }
      vsCard.appendChild(chips);
    }
  }

  // -------------------------------------------------------------------
  // Tabs
  // -------------------------------------------------------------------
  function switchTab(tab) {
    state.activeTab = tab;
    for (const name of ["inbox", "history", "devices", "screentime", "sync"]) {
      const btn = $(`tab-${name}`);
      const view = $(`view-${name}`);
      const active = name === tab;
      btn.classList.toggle("active", active);
      btn.setAttribute("aria-selected", active ? "true" : "false");
      view.classList.toggle("hidden", !active);
    }
    if (tab === "devices") {
      renderDevicesGrid();
    } else if (tab === "screentime") {
      renderScreenTime();
      fetchScreenTime(false);
    } else if (tab === "sync") {
      renderDesktopSync();
      fetchDesktopSync(false);
    }
  }

  // -------------------------------------------------------------------
  // Event Wiring
  // -------------------------------------------------------------------
  function wireEvents() {
    // Tabs
    document.querySelectorAll(".tab[data-tab]").forEach((btn) => {
      btn.addEventListener("click", () => switchTab(btn.dataset.tab));
    });

    // Device identity selectors
    $("my-device-select").addEventListener("change", (ev) => {
      state.myDevice = ev.target.value;
      localStorage.setItem(LS_DEVICE, state.myDevice);
      $("sender-input").placeholder = state.myDevice;
      renderBadges();
      renderInbox();
    });

    $("target-select").addEventListener("change", (ev) => {
      state.targetDevice = ev.target.value;
      localStorage.setItem(LS_TARGET, state.targetDevice);
      renderDeviceSelectors();
    });

    // Inbox toggles
    $("chk-include-shared").checked = state.includeShared;
    $("chk-include-shared").addEventListener("change", (ev) => {
      state.includeShared = ev.target.checked;
      localStorage.setItem(LS_INCLUDE_SHARED, state.includeShared ? "1" : "0");
      renderBadges();
      renderInbox();
    });

    $("chk-inbox-done").addEventListener("change", (ev) => {
      state.showInboxDone = ev.target.checked;
      renderInbox();
    });

    // Composer actions
    $("btn-send").addEventListener("click", sendDrop);
    $("btn-clear-composer").addEventListener("click", () => {
      $("composer-input").value = "";
      clearAttachedFile();
      $("composer-status").classList.add("hidden");
      $("composer-input").focus();
    });
    $("btn-attach").addEventListener("click", () => $("file-input").click());
    $("btn-clear-file").addEventListener("click", clearAttachedFile);
    $("file-input").addEventListener("change", (ev) => {
      if (ev.target.files && ev.target.files[0]) {
        setAttachedFile(ev.target.files[0]);
      }
    });

    $("composer-input").addEventListener("keydown", (ev) => {
      if ((ev.ctrlKey || ev.metaKey) && ev.key === "Enter") {
        ev.preventDefault();
        sendDrop();
      }
    });

    // Drag & drop files onto composer box
    const dropZone = $("drop-zone");
    ["dragenter", "dragover"].forEach((name) => {
      dropZone.addEventListener(name, (ev) => {
        ev.preventDefault();
        dropZone.classList.add("drag-over");
      });
    });
    ["dragleave", "drop"].forEach((name) => {
      dropZone.addEventListener(name, (ev) => {
        ev.preventDefault();
        dropZone.classList.remove("drag-over");
      });
    });
    dropZone.addEventListener("drop", (ev) => {
      const files = ev.dataTransfer && ev.dataTransfer.files;
      if (files && files.length > 0) {
        setAttachedFile(files[0]);
      }
    });

    // Paste image / file support
    document.addEventListener("paste", (ev) => {
      if (state.activeTab !== "inbox") return;
      if (!$("modal-device").classList.contains("hidden") || !$("modal-settings").classList.contains("hidden")) {
        return;
      }
      const items = ev.clipboardData && ev.clipboardData.items;
      if (!items) return;
      for (const item of items) {
        if (item.kind === "file") {
          const file = item.getAsFile();
          if (file) {
            const ext = (file.type && file.type.split("/")[1]) || "bin";
            const named = file.name && file.name !== "image.png"
              ? file
              : new File([file], `paste-${Date.now()}.${ext}`, { type: file.type || "application/octet-stream" });
            setAttachedFile(named);
            toast(`Attached ${named.name}`, "ok");
            ev.preventDefault();
            return;
          }
        }
      }
    });

    // History search & filter chips
    $("history-search").addEventListener("input", (ev) => {
      state.historyQuery = ev.target.value;
      renderHistory();
    });
    document.querySelectorAll("#history-filters .chip").forEach((chip) => {
      chip.addEventListener("click", () => {
        state.historyFilter = chip.dataset.filter;
        document.querySelectorAll("#history-filters .chip").forEach((c) => {
          c.classList.toggle("active", c === chip);
        });
        renderHistory();
      });
    });

    // Devices toolbar
    $("btn-refresh-devices").addEventListener("click", refreshDevicesStatus);
    $("btn-add-device").addEventListener("click", () => openDeviceModal(null));

    // Screen Time controls
    document.querySelectorAll("#st-range-chips .chip").forEach((chip) => {
      chip.addEventListener("click", () => {
        state.stDays = Number(chip.dataset.days || 1);
        document.querySelectorAll("#st-range-chips .chip").forEach((c) => {
          c.classList.toggle("active", c === chip);
        });
        fetchScreenTime();
      });
    });
    $("st-date-picker").addEventListener("change", (ev) => {
      state.stDate = ev.target.value || todayLocalIso();
      fetchScreenTime();
    });
    $("btn-st-refresh").addEventListener("click", () => fetchScreenTime(false));

    // Device modal form
    $("form-device").addEventListener("submit", async (ev) => {
      ev.preventDefault();
      const id = $("dev-id").value.trim();
      const payload = {
        name: $("dev-name").value.trim(),
        ip: $("dev-ip").value.trim(),
        probe_port: Number($("dev-port").value || 0),
        mac: $("dev-mac").value.trim(),
        broadcast: $("dev-broadcast").value.trim() || "255.255.255.255",
      };
      try {
        const path = id ? `/api/devices/${encodeURIComponent(id)}` : "/api/devices";
        await apiFetch(path, {
          method: id ? "PUT" : "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(payload),
        });
        closeModal("modal-device");
        toast(id ? "Device updated" : "Device added", "ok");
      } catch (e) {
        toast(e.message, "err");
      }
    });

    $("btn-delete-device").addEventListener("click", async () => {
      const id = $("dev-id").value.trim();
      if (!id) return;
      try {
        await apiFetch(`/api/devices/${encodeURIComponent(id)}`, { method: "DELETE" });
        closeModal("modal-device");
        toast("Device deleted");
      } catch (e) {
        toast(e.message, "err");
      }
    });

    // Header buttons
    $("btn-notify").addEventListener("click", toggleNotifications);
    $("btn-settings").addEventListener("click", openSettingsModal);
    $("btn-help").addEventListener("click", () => $("modal-help").classList.remove("hidden"));

    // Settings modal form
    $("form-settings").addEventListener("submit", async (ev) => {
      ev.preventDefault();
      const payload = {
        retention_days: Number($("set-retention-days").value || 14),
        done_retention_hours: Number($("set-done-hours").value || 24),
        max_upload_mb: Number($("set-max-upload").value || 50),
        ytdlp_url: $("set-ytdlp-url").value.trim(),
      };
      const newTok = $("set-ytdlp-token").value.trim();
      if (newTok) payload.ytdlp_token = newTok;
      try {
        const data = await apiFetch("/api/settings", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(payload),
        });
        if (data.settings) state.settings = data.settings;
        closeModal("modal-settings");
        renderAll();
        toast("Settings saved", "ok");
      } catch (e) {
        toast(e.message, "err");
      }
    });

    $("btn-run-cleanup").addEventListener("click", async () => {
      try {
        const data = await apiFetch("/api/cleanup", { method: "POST", body: "{}" });
        toast(`Cleanup done: ${data.removed_items || 0} items, ${data.removed_files || 0} files removed`, "ok");
        await refreshSnapshot();
      } catch (e) {
        toast(e.message, "err");
      }
    });

    $("btn-forget-token").addEventListener("click", () => {
      state.token = "";
      localStorage.removeItem(LS_TOKEN);
      closeModal("modal-settings");
      connectSSE();
      toast("Stored auth token cleared");
    });

    // Token auth modal
    $("form-auth").addEventListener("submit", (ev) => {
      ev.preventDefault();
      const tok = $("auth-token-input").value.trim();
      if (!tok) return;
      state.token = tok;
      localStorage.setItem(LS_TOKEN, tok);
      $("auth-token-input").value = "";
      hideAuthModal();
      connectSSE();
    });

    // Close modals via data-close
    document.querySelectorAll("[data-close]").forEach((node) => {
      node.addEventListener("click", () => closeModal(node.dataset.close));
    });

    // Keyboard shortcuts
    document.addEventListener("keydown", (ev) => {
      if (ev.key === "Escape") {
        closeTopModal();
        return;
      }
      const tag = (document.activeElement && document.activeElement.tagName) || "";
      const typing = tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT";
      if (typing) return;

      if (ev.key === "?") {
        $("modal-help").classList.remove("hidden");
      } else if (ev.key === "/") {
        ev.preventDefault();
        switchTab("history");
        $("history-search").focus();
      } else if (ev.key === "1") {
        switchTab("inbox");
      } else if (ev.key === "2") {
        switchTab("history");
      } else if (ev.key === "3") {
        switchTab("devices");
      } else if (ev.key === "4") {
        switchTab("screentime");
      } else if (ev.key === "5") {
        switchTab("sync");
      }
    });

    const syncRefreshBtn = $("btn-sync-refresh");
    if (syncRefreshBtn) {
      syncRefreshBtn.addEventListener("click", () => fetchDesktopSync(false, true));
    }

    // Refresh relative timestamps once per minute (pure UI timer, zero network/disk)
    setInterval(() => {
      if (state.activeTab === "inbox") renderInbox();
      if (state.activeTab === "history") renderHistory();
    }, 60000);
  }

  wireEvents();
  updateNotifyButton();
  connectSSE();
})();
