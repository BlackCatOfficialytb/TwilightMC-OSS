(function () {
  "use strict";

  const state = {
    corner: "bottom-right",
    collapsed: false,
    drawerOpen: true,
    visible: {
      running: true,
      completed: true,
      failed: true,
    },
  };

  const dock = document.getElementById("tasks-dock");
  const widget = document.getElementById("tasks-widget");
  const pill = document.getElementById("tasks-pill");
  const collapseBtn = document.getElementById("widget-collapse");
  const workspace = document.getElementById("workspace");
  const drawerToggle = document.getElementById("console-toggle");
  const drawerSwitch = document.getElementById("drawer-switch");
  const drawerHideBtn = document.getElementById("console-hide-btn");
  const consoleArrow = document.getElementById("console-arrow");
  const consoleBody = document.getElementById("console-body");
  const consoleClearBtn = document.getElementById("console-clear");
  const consoleCopyBtn = document.getElementById("console-copy");
  const toastEl = document.getElementById("toast");
  const offsetReadout = document.getElementById("offset-readout");

  let toastTimer = null;

  function toast(message) {
    toastEl.textContent = message;
    toastEl.classList.add("show");
    window.clearTimeout(toastTimer);
    toastTimer = window.setTimeout(function () {
      toastEl.classList.remove("show");
    }, 2200);
  }

  async function copyText(text) {
    try {
      if (navigator.clipboard && navigator.clipboard.writeText) {
        await navigator.clipboard.writeText(text);
        return true;
      }
    } catch (_err) {
      // fall through to legacy copy below
    }
    const area = document.createElement("textarea");
    area.value = text;
    area.setAttribute("readonly", "");
    area.style.position = "fixed";
    area.style.opacity = "0";
    document.body.appendChild(area);
    area.select();
    let ok = false;
    try {
      ok = document.execCommand("copy");
    } catch (_err) {
      ok = false;
    }
    document.body.removeChild(area);
    return ok;
  }

  function timestamp() {
    const now = new Date();
    const pad = function (n) {
      return String(n).padStart(2, "0");
    };
    return "[" + pad(now.getHours()) + ":" + pad(now.getMinutes()) + ":" + pad(now.getSeconds()) + "]";
  }

  function appendConsole(message, tone) {
    const existingEmpty = consoleBody.querySelector(".console-empty");
    if (existingEmpty) existingEmpty.remove();

    const line = document.createElement("div");
    line.className = "console-line";

    const time = document.createElement("span");
    time.className = "log-time";
    time.textContent = timestamp();

    const tag = document.createElement("span");
    tag.className = "log-tag" + (tone ? " " + tone : "");
    tag.textContent = "[TwilightMC]";

    const text = document.createElement("span");
    text.textContent = " " + message;

    line.appendChild(time);
    line.appendChild(document.createTextNode(" "));
    line.appendChild(tag);
    line.appendChild(text);
    consoleBody.appendChild(line);
    consoleBody.scrollTop = consoleBody.scrollHeight;

    consoleClearBtn.disabled = false;
    consoleCopyBtn.disabled = false;
  }

  function updateOffsetReadout() {
    if (state.corner.indexOf("bottom") === 0) {
      offsetReadout.textContent = state.drawerOpen
        ? "bottom offset: 206px (above open drawer)"
        : "bottom offset: 54px (above collapsed bar)";
    } else {
      offsetReadout.textContent = "top offset: 16px (below topbar, clear of sidebar)";
    }
  }

  function setCorner(corner) {
    state.corner = corner;
    dock.dataset.corner = corner;
    document.querySelectorAll("[data-corner-btn]").forEach(function (btn) {
      const active = btn.dataset.cornerBtn === corner;
      btn.classList.toggle("active", active);
      btn.setAttribute("aria-pressed", String(active));
    });
    updateOffsetReadout();
  }

  function setCollapsed(collapsed) {
    state.collapsed = collapsed;
    widget.hidden = collapsed;
    pill.hidden = !collapsed;
    collapseBtn.setAttribute("aria-expanded", String(!collapsed));
    pill.setAttribute("aria-expanded", String(!collapsed));
    document.querySelectorAll("[data-widget-state]").forEach(function (btn) {
      const active = btn.dataset.widgetState === (collapsed ? "collapsed" : "expanded");
      btn.classList.toggle("active", active);
      btn.setAttribute("aria-pressed", String(active));
    });
  }

  function setDrawerOpen(open) {
    state.drawerOpen = open;
    workspace.classList.toggle("drawer-open", open);
    drawerToggle.setAttribute("aria-expanded", String(open));
    drawerSwitch.setAttribute("aria-checked", String(open));
    consoleArrow.textContent = open ? "▾" : "▸";
    drawerHideBtn.textContent = open ? "Hide" : "Show";
    updateOffsetReadout();
  }

  function applyVisibility() {
    document.querySelectorAll(".task-card").forEach(function (card) {
      const group = card.dataset.group;
      const dismissed = card.dataset.dismissed === "true";
      const hide = dismissed || !state.visible[group];
      card.classList.toggle("is-hidden", hide);
    });
    updateSummary();
  }

  function updateSummary() {
    const cards = Array.from(document.querySelectorAll(".task-card"));
    const visible = cards.filter(function (card) {
      return !card.classList.contains("is-hidden");
    });
    const active = visible.filter(function (card) {
      return card.dataset.active === "true";
    });
    const runningVisible = visible.some(function (card) {
      return card.dataset.task === "running";
    });
    let pct = 100;
    if (active.length > 0) pct = runningVisible ? 67 : 0;

    document.getElementById("widget-count").textContent = String(visible.length);
    document.getElementById("pill-meta").textContent = active.length + " active · " + pct + "%";
    document.getElementById("tasks-empty").hidden = visible.length > 0;
  }

  // ---- Corner buttons ------------------------------------------------------
  document.querySelectorAll("[data-corner-btn]").forEach(function (btn) {
    btn.addEventListener("click", function () {
      setCorner(btn.dataset.cornerBtn);
    });
  });

  // ---- Expanded / collapsed pill ------------------------------------------
  collapseBtn.addEventListener("click", function () {
    setCollapsed(true);
  });

  pill.addEventListener("click", function () {
    setCollapsed(false);
  });

  document.querySelectorAll("[data-widget-state]").forEach(function (btn) {
    btn.addEventListener("click", function () {
      setCollapsed(btn.dataset.widgetState === "collapsed");
    });
  });

  document.addEventListener("keydown", function (event) {
    if (event.key === "Escape" && !state.collapsed) {
      setCollapsed(true);
    }
  });

  // ---- Console Drawer ------------------------------------------------------
  drawerToggle.addEventListener("click", function () {
    setDrawerOpen(!state.drawerOpen);
  });

  drawerHideBtn.addEventListener("click", function () {
    setDrawerOpen(!state.drawerOpen);
  });

  drawerSwitch.addEventListener("click", function () {
    setDrawerOpen(!state.drawerOpen);
  });

  consoleClearBtn.addEventListener("click", function () {
    consoleBody.innerHTML = '<div class="console-empty">No console output.</div>';
    consoleClearBtn.disabled = true;
    consoleCopyBtn.disabled = true;
    toast("Console cleared");
  });

  consoleCopyBtn.addEventListener("click", async function () {
    const lines = Array.from(consoleBody.querySelectorAll(".console-line")).map(function (line) {
      return line.textContent.replace(/\s+/g, " ").trim();
    });
    if (lines.length === 0) return;
    const ok = await copyText(lines.join("\n"));
    toast(ok ? "Console copied to clipboard" : "Clipboard unavailable");
  });

  // ---- Task visibility toggles --------------------------------------------
  ["running", "completed", "failed"].forEach(function (group) {
    const input = document.getElementById("toggle-" + group);
    input.addEventListener("change", function () {
      state.visible[group] = input.checked;
      applyVisibility();
    });
  });

  // ---- Running task: Manage -----------------------------------------------
  document.getElementById("manage-btn").addEventListener("click", function () {
    const card = document.querySelector('[data-task="running"]');
    card.classList.add("card-flash");
    window.setTimeout(function () {
      card.classList.remove("card-flash");
    }, 900);
    appendConsole("Focusing Resourcify download in Console");
    toast("Managing Resourcify download");
  });

  // ---- Completed task: Clear ----------------------------------------------
  document.querySelector("[data-clear-completed]").addEventListener("click", function () {
    const card = document.querySelector('[data-task="completed"]');
    card.dataset.dismissed = "true";
    applyVisibility();
    toast("Cleared completed task");
  });

  // ---- Failed task: Copy URL / Retry / Dismiss ----------------------------
  document.querySelector("[data-copy-url]").addEventListener("click", async function () {
    const url = document.getElementById("failed-url").textContent.trim();
    const ok = await copyText(url);
    toast(ok ? "Copied URL to clipboard" : "Clipboard unavailable");
  });

  const failedCard = document.querySelector('[data-task="failed"]');

  document.querySelector("[data-retry]").addEventListener("click", function () {
    if (failedCard.dataset.state !== "failed") return;
    failedCard.dataset.state = "retrying";
    failedCard.dataset.active = "true";
    appendConsole("Retrying Sodium 0.6.5 from mirror 2/2...", "warn");
    toast("Retrying failed download…");
    updateSummary();

    window.setTimeout(function () {
      failedCard.dataset.state = "resolved";
      failedCard.dataset.active = "false";
      failedCard.dataset.group = "completed";
      appendConsole("Sodium 0.6.5 downloaded · SHA-1 verified", "good");
      applyVisibility();
      toast("Sodium download completed");
    }, 1400);
  });

  document.querySelector("[data-dismiss-resolved]").addEventListener("click", function () {
    failedCard.dataset.dismissed = "true";
    applyVisibility();
    toast("Dismissed task");
  });

  // ---- Initial state -------------------------------------------------------
  setCorner(state.corner);
  setCollapsed(false);
  setDrawerOpen(true);
  applyVisibility();
})();
