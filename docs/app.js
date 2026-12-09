(() => {
  "use strict";

  const cache = new Map();
  const root = document.getElementById("app-root");
  const drawer = document.getElementById("fault-drawer");
  const drawerBackdrop = document.getElementById("drawer-backdrop");
  const drawerBadges = document.getElementById("drawer-badges");
  const drawerBody = document.getElementById("drawer-body");
  const toastEl = document.getElementById("toast");

  const I18N = window.ES_LAW_I18N;
  const t = (k, vars) => I18N.t(k, vars);

  const VERDICT_CLS = {
    confirmed_genuine: "badge-red",
    official_compilation_defect: "badge-amber",
    multi_section_or_bundle: "badge-purple",
    parser_artifact: "badge-slate",
    outdated_flag: "badge-amber",
  };

  const KIND_BADGE_CLS = {
    danglingRef: "badge-red",
    refToDerogated: "badge-red",
    articleGap: "badge-amber",
    subdivisionGap: "badge-amber",
    duplicateArticle: "badge-purple",
    preDollarizationFigure: "badge-amber",
    supersededLawRef: "badge-slate",
    staleInstitution: "badge-slate",
  };

  const state = {
    tab: "overview",
    faultScope: "genuine", // genuine | proved | compilation | banking | outdated
    faultSearch: "",
    faultMateria: "",
    faultKind: "",
    faultVerdict: "",
    faultSort: "materia",
    faultPage: 1,
    faultPageSize: 50,
    filteredFaults: [],
    activeFaultIdx: -1,
    semFilter: "all",
    pgTab: "tax_cliff",
    // Playground states
    billFixes: { lb13: false, lb189_1: false, lb189_2: false, lbcsac157: false },
    fosoSm: 50.5,
    datosNatural: true,
    datosPrivate: false,
    bankFp: 50,
    bankRwa: 500,
    bankPasivos: 600,
    bankMinCap: 50,
    taxCents: 660001,
    taxRepaired: false,
    penalMinYr: 12,
    penalMaxYr: 15,
    penalPerpetual: false,
    // Overlaps states
    overlapSearch: "",
    overlapFeaturedOnly: false,
    overlapMateria: "",
    overlapExpanded: new Set(["datos personales", "doctrina legal", "consentimiento informado"]),
    // Statutes states
    statuteSearch: "",
    statuteMateria: "",
    statuteFaultsOnly: false,
    statutePage: 1,
  };

  /* -------------------- Utilities -------------------- */
  function esc(str) {
    if (str == null) return "";
    return String(str)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  }

  function fmtNum(n) {
    return Number(n || 0).toLocaleString("en-US");
  }

  function showToast(msg) {
    toastEl.textContent = msg;
    toastEl.hidden = false;
    clearTimeout(showToast._t);
    showToast._t = setTimeout(() => { toastEl.hidden = true; }, 2200);
  }

  async function loadData(name) {
    if (cache.has(name)) return cache.get(name);
    const res = await fetch(`data/${name}`);
    if (!res.ok) throw new Error(`Failed to fetch data/${name} (${res.status})`);
    const json = await res.json();
    cache.set(name, json);
    return json;
  }

  function highlightLean(code) {
    // Tokenize line by line safely without corrupting HTML entities
    return code.split("\n").map((line) => {
      const cmtIdx = line.indexOf("--");
      let main = line;
      let cmt = "";
      if (cmtIdx !== -1) {
        // Ignore "--" inside strings
        const before = line.slice(0, cmtIdx);
        const quoteCount = (before.match(/"/g) || []).length;
        if (quoteCount % 2 === 0) {
          main = before;
          cmt = line.slice(cmtIdx);
        }
      }
      // Split strings first
      const parts = main.split(/("(?:[^"\\]|\\.)*")/g);
      const rendered = parts.map((part, idx) => {
        if (idx % 2 === 1) {
          return `<span class="tok-str">${esc(part)}</span>`;
        }
        let s = esc(part);
        s = s.replace(/\b(theorem|def|structure|inductive|where|namespace|end|open|import|by|let|if|then|else|fun|exact|refine|unfold|have|constructor|dsimp|simp|only|deriving|set_option)\b/g,
          '<span class="tok-kw">$1</span>');
        s = s.replace(/\b(decide|omega|rfl|true|false|none|some|Prop|Nat|Bool|String|List|Fault)\b/g,
          '<span class="tok-fn">$1</span>');
        s = s.replace(/\b(\d[\d_]*)\b/g, '<span class="tok-num">$1</span>');
        return s;
      }).join("");
      return rendered + (cmt ? `<span class="tok-cmt">${esc(cmt)}</span>` : "");
    }).join("\n");
  }

  function badgeVerdict(verdict) {
    const cls = VERDICT_CLS[verdict] || "badge-slate";
    return `<span class="badge ${cls}">${esc(I18N.verdictLabel(verdict))}</span>`;
  }

  function badgeKind(kind) {
    const cls = KIND_BADGE_CLS[kind] || "badge-slate";
    return `<span class="badge ${cls}">${esc(I18N.kindLabel(kind))}</span>`;
  }

  /* -------------------- Language Selector -------------------- */
  function applyShellTranslations() {
    document.title = t("pageTitle");
    const setHtml = (id, key) => { const el = document.getElementById(id); if (el) el.innerHTML = t(key); };
    const setText = (id, key) => { const el = document.getElementById(id); if (el) el.textContent = t(key); };
    setText("brand-title", "brandTitle");
    setHtml("brand-sub", "brandSub");
    setText("nav-lbl-overview", "navOverview");
    setText("nav-lbl-faults", "navFaults");
    setText("nav-lbl-semantics", "navSemantics");
    setText("nav-lbl-overlaps", "navOverlaps");
    setText("nav-lbl-statutes", "navStatutes");
    setText("trust-badge", "trustBadge");
    setHtml("trust-jobs", "trustJobs");
    setHtml("trust-sorry", "trustSorry");
    setHtml("trust-native", "trustNative");
    setHtml("trust-axioms", "trustAxioms");
    setHtml("trust-sources", "trustSources");
    setHtml("footer-desc", "footerDesc");
    setText("footer-banking", "footerBanking");
    setText("footer-national", "footerNational");
    setText("footer-source", "footerSource");
    setText("drawer-prev", "prevBtn");
    setText("drawer-next", "nextBtn");

    const cur = I18N.getLang();
    document.querySelectorAll(".lang-opt").forEach((btn) => {
      const active = btn.dataset.lang === cur;
      btn.classList.toggle("active", active);
      btn.setAttribute("aria-pressed", String(active));
    });
  }

  function initLang() {
    applyShellTranslations();
    document.querySelectorAll(".lang-opt").forEach((btn) => {
      btn.addEventListener("click", () => {
        if (btn.dataset.lang === I18N.getLang()) return;
        const wasDrawerIdx = drawer.classList.contains("open") ? state.activeFaultIdx : -1;
        I18N.setLang(btn.dataset.lang);
        applyShellTranslations();
        renderRoute(wasDrawerIdx);
      });
    });
  }

  /* -------------------- Theme Toggle -------------------- */
  function initTheme() {
    const saved = localStorage.getItem("es-law-theme") || "light";
    document.documentElement.setAttribute("data-theme", saved);
    updateThemeIcon(saved);
    document.getElementById("theme-toggle").addEventListener("click", () => {
      const cur = document.documentElement.getAttribute("data-theme");
      const next = cur === "dark" ? "light" : "dark";
      document.documentElement.setAttribute("data-theme", next);
      localStorage.setItem("es-law-theme", next);
      updateThemeIcon(next);
    });
  }

  function updateThemeIcon(theme) {
    document.getElementById("theme-icon").textContent = theme === "dark" ? "☀" : "☾";
  }

  /* -------------------- URL Hash Routing -------------------- */
  function parseHash() {
    const raw = (location.hash || "#overview").slice(1);
    const [path, qs] = raw.split("?");
    const params = new URLSearchParams(qs || "");
    const validTabs = new Set(["overview", "faults", "semantics", "overlaps", "statutes"]);
    state.tab = validTabs.has(path) ? path : "overview";

    if (state.tab === "faults") {
      if (params.has("scope")) state.faultScope = params.get("scope");
      if (params.has("materia")) state.faultMateria = params.get("materia");
      if (params.has("kind")) state.faultKind = params.get("kind");
      if (params.has("verdict")) state.faultVerdict = params.get("verdict");
      if (params.has("q")) state.faultSearch = params.get("q");
      return { openId: params.get("id") || null };
    }
    if (state.tab === "semantics") {
      if (params.has("pg")) state.pgTab = params.get("pg");
      if (params.has("suite")) state.semFilter = params.get("suite");
    }
    if (state.tab === "overlaps" && params.has("term")) {
      state.overlapSearch = params.get("term");
      state.overlapExpanded.add(params.get("term"));
    }
    return { openId: null };
  }

  function navigate(tab, params = {}) {
    const usp = new URLSearchParams();
    for (const [k, v] of Object.entries(params)) {
      if (v !== "" && v != null) usp.set(k, v);
    }
    const qs = usp.toString();
    const targetHash = `#${tab}${qs ? "?" + qs : ""}`;
    if (location.hash === targetHash) {
      renderRoute();
    } else {
      location.hash = targetHash;
    }
  }

  function updateNavHighlight() {
    document.querySelectorAll(".nav-btn").forEach((btn) => {
      btn.classList.toggle("active", btn.dataset.tab === state.tab);
    });
  }

  /* -------------------- OVERVIEW VIEW -------------------- */
  async function renderOverview() {
    const ov = await loadData("overview.json");
    const k = ov.kpis;

    const domainEntries = Object.entries(ov.confirmed_genuine_by_materia)
      .sort((a, b) => b[1] - a[1]);
    const maxDom = domainEntries.length ? domainEntries[0][1] : 1;

    const kindEntries = Object.entries(ov.triage_by_kind_and_verdict)
      .map(([kind, counts]) => {
        const total = Object.values(counts).reduce((a, b) => a + b, 0);
        return { kind, counts, total };
      })
      .sort((a, b) => b.total - a.total);

    const spotlightsRaw = [
      {
        badgeCls: "badge-red",
        badge: "Critical · 2025 Tax Cliff (D.L. 293)",
        title: "Earning $0.01 More in LIR Art. 37 Costs $212.12–$253.60 in Tax!",
        desc: "April 2025 D.L. 293 raised the personal exemption to $6,600 but forgot to adjust Tramo II & III fixed quotas — proved non-monotonic in exact USD cents (plus a Lean-proved fix!).",
        foot: "Try live 2025 Tax Cliff simulator →",
        action: () => navigate("semantics", { pg: "tax_cliff" }),
      },
      {
        badgeCls: "badge-red",
        badge: "Critical · Penal Code Art. 66",
        title: "Empty Sentencing Intervals [min, max/2] on 68 Live Crimes (+10 Even for Necessary Accomplices!)",
        desc: "For Peculado (12–15 yr), Hurto (6–8 yr), and 66 other live offenses, Código Penal Art. 66 mandates impossible empty intervals like [12 yr, 10 yr] = ∅ — plus 2026 Reform (90) perpetual gaps.",
        foot: "Test Penal Art. 66 interval checker →",
        action: () => navigate("semantics", { pg: "penal_art66" }),
      },
      {
        badgeCls: "badge-red",
        badge: "Hohfeldian · Crypto (Jan 2025 Reform)",
        title: "Internal Hohfeldian Contradiction in Reformed Ley Bitcoin Art. 1 & Broken Art. 14 → Art. 8",
        desc: "D.L. 199 (Jan 2025) pairs 'poder liberatorio ilimitado' (Power) with 'aceptación voluntaria' (Immunity) in one sentence, leaves Art. 13 contradicting Art. 7, and leaves Art. 14 citing repealed Art. 8.",
        foot: "Inspect 4 Crypto Hohfeld proofs →",
        action: () => navigate("semantics", { suite: "crypto" }),
      },
      {
        badgeCls: "badge-red",
        badge: "Critical · Banking Logic",
        title: "Mathematically Vacuous Bank Recovery Trigger (LESFGD Art. 18)",
        desc: "Compares REQUIRED capital (instead of ACTUAL capital) against the legal minimum — proved impossible to trigger for every bank in the universe.",
        foot: "Try live solvency simulator →",
        action: () => navigate("semantics", { pg: "banking_solvency" }),
      },
      {
        badgeCls: "badge-red",
        badge: "Verified Live · Bill Linter",
        title: "March 2026 Repeal of Ley de Bancos Art. 10 Broke 4 Live Citations",
        desc: "Our Lean 4 bill linter flagged 4 broken references across LB & LBCSAC — which CENDOC's live 2026 consolidated PDF later confirmed occurred in reality.",
        foot: "Open interactive bill linter →",
        action: () => navigate("semantics", { pg: "bill_lint" }),
      },
      {
        badgeCls: "badge-purple",
        badge: "Hohfeldian · Labor & Constitution",
        title: "Constitución Art. 38(6) vs. Código de Trabajo Art. 169 (Fuerza Mayor Overtime)",
        desc: "Formal Hohfeldian ClaimRight-vs-Privilege proof showing Art. 169 strips the constitutionally guaranteed overtime surcharge — plus Labor × Crypto BTC wage immunity.",
        foot: "Inspect 4 Labor Hohfeld proofs →",
        action: () => navigate("semantics", { suite: "labor" }),
      },
    ];
    const spotlights = spotlightsRaw.map((s, idx) => I18N.spotlightText(idx, s));

    root.innerHTML = `
      <div class="section-header">
        <div>
          <h1 class="section-title">${t("ovTitle")}</h1>
          <p class="section-desc">${t("ovDesc")}</p>
        </div>
        <div class="chip-row">
          <button class="btn" id="cta-browse-faults">${esc(t("ctaFaults"))}</button>
          <button class="btn-ghost" id="cta-playgrounds">${esc(t("ctaPlaygrounds"))}</button>
        </div>
      </div>

      <section class="kpi-grid">
        <div class="kpi-card" data-go="statutes">
          <div class="kpi-label">${esc(t("kpiStatutes"))}</div>
          <div class="kpi-value accent">${fmtNum(k.statutes_modeled)}</div>
          <div class="kpi-sub">${esc(t("kpiStatutesSub", { domains: k.domains, articles: fmtNum(k.articles) }))}</div>
        </div>
        <div class="kpi-card" data-go="faults-genuine">
          <div class="kpi-label">${esc(t("kpiGenuine"))}</div>
          <div class="kpi-value danger">${fmtNum(k.confirmed_genuine)}</div>
          <div class="kpi-sub">${esc(t("kpiGenuineSub", { proved: fmtNum(k.mechanical_faults_proved) }))}</div>
        </div>
        <div class="kpi-card" data-go="faults-proved">
          <div class="kpi-label">${esc(t("kpiValidRefs"))}</div>
          <div class="kpi-value success">${fmtNum(k.valid_refs_proved)}</div>
          <div class="kpi-sub">${esc(t("kpiValidRefsSub", { banking: fmtNum(k.banking_valid_refs) }))}</div>
        </div>
        <div class="kpi-card" data-go="semantics">
          <div class="kpi-label">${esc(t("kpiTheorems"))}</div>
          <div class="kpi-value accent">${fmtNum(k.formal_theorems)}</div>
          <div class="kpi-sub">${esc(t("kpiTheoremsSub"))}</div>
        </div>
        <div class="kpi-card" data-go="overlaps">
          <div class="kpi-label">${esc(t("kpiOverlaps"))}</div>
          <div class="kpi-value">${fmtNum(k.overlapping_terms)}</div>
          <div class="kpi-sub">${esc(t("kpiOverlapsSub", { defs: fmtNum(k.definitions_extracted) }))}</div>
        </div>
        <div class="kpi-card" data-go="faults-outdated">
          <div class="kpi-label">${esc(t("kpiOutdated"))}</div>
          <div class="kpi-value">${fmtNum(k.outdated_flagged)}</div>
          <div class="kpi-sub">${esc(t("kpiOutdatedSub", { svc: fmtNum(ov.outdated_by_kind.preDollarizationFigure) }))}</div>
        </div>
      </section>

      <h2 class="card-title" style="margin-bottom:10px;font-size:18px;">${esc(t("flagshipHeading"))}</h2>
      <section class="spotlight-grid" id="spotlight-grid">
        ${spotlights.map((s, i) => `
          <article class="spotlight-card" data-spot="${i}">
            <div><span class="badge ${s.badgeCls}">${esc(s.badge)}</span></div>
            <div class="spotlight-title">${esc(s.title)}</div>
            <p class="spotlight-desc">${esc(s.desc)}</p>
            <div class="spotlight-foot"><span>${esc(s.foot)}</span></div>
          </article>
        `).join("")}
      </section>

      <section class="two-col">
        <div class="card card-pad">
          <h2 class="card-title">${esc(t("domainsTitle"))}</h2>
          <p class="card-subtitle">${esc(t("domainsSub"))}</p>
          <div class="bar-list">
            ${domainEntries.map(([dom, count]) => `
              <div class="bar-row" data-domain="${esc(dom)}">
                <div class="bar-label">${esc(dom)}</div>
                <div class="bar-track"><div class="bar-fill" style="width:${(count / maxDom * 100).toFixed(1)}%"></div></div>
                <div class="bar-val">${count}</div>
              </div>
            `).join("")}
          </div>
        </div>

        <div class="card card-pad">
          <h2 class="card-title">${esc(t("triageTitle"))}</h2>
          <p class="card-subtitle">${esc(t("triageSub"))}</p>
          <div class="stacked-group">
            ${kindEntries.map(({ kind, counts, total }) => {
              const g = counts.confirmed_genuine || 0;
              const c = counts.official_compilation_defect || 0;
              const b = counts.multi_section_or_bundle || 0;
              const p = counts.parser_artifact || 0;
              return `
                <div>
                  <div class="stacked-item-head">
                    <strong>${esc(I18N.kindLabel(kind))}</strong>
                    <span>${t("genuineOfProved", { g, t: total })}</span>
                  </div>
                  <div class="stacked-bar">
                    ${g ? `<div class="seg-genuine" style="width:${(g/total*100).toFixed(1)}%"></div>` : ""}
                    ${c ? `<div class="seg-compilation" style="width:${(c/total*100).toFixed(1)}%"></div>` : ""}
                    ${b ? `<div class="seg-bundle" style="width:${(b/total*100).toFixed(1)}%"></div>` : ""}
                    ${p ? `<div class="seg-parser" style="width:${(p/total*100).toFixed(1)}%"></div>` : ""}
                  </div>
                </div>
              `;
            }).join("")}
          </div>
          <div class="legend">
            <span class="legend-item"><span class="dot seg-genuine"></span> ${esc(t("legGenuine", { n: k.confirmed_genuine }))}</span>
            <span class="legend-item"><span class="dot seg-compilation"></span> ${esc(t("legCompilation", { n: k.official_compilation_defect }))}</span>
            <span class="legend-item"><span class="dot seg-bundle"></span> ${esc(t("legBundle", { n: k.multi_section_or_bundle }))}</span>
            <span class="legend-item"><span class="dot seg-parser"></span> ${esc(t("legParser", { n: k.parser_artifact }))}</span>
          </div>
        </div>
      </section>
    `;

    document.getElementById("cta-browse-faults").addEventListener("click", () => {
      state.faultMateria = ""; state.faultKind = ""; state.faultSearch = ""; state.faultVerdict = "";
      navigate("faults", { scope: "genuine" });
    });
    document.getElementById("cta-playgrounds").addEventListener("click", () => {
      navigate("semantics", { pg: "bill_lint" });
    });

    root.querySelectorAll(".kpi-card").forEach((el) => {
      el.addEventListener("click", () => {
        const go = el.dataset.go;
        if (go === "statutes") navigate("statutes");
        else if (go === "faults-genuine") navigate("faults", { scope: "genuine" });
        else if (go === "faults-proved") navigate("faults", { scope: "proved" });
        else if (go === "faults-outdated") navigate("faults", { scope: "outdated" });
        else if (go === "semantics") navigate("semantics");
        else if (go === "overlaps") navigate("overlaps");
      });
    });

    root.querySelectorAll(".spotlight-card").forEach((el) => {
      el.addEventListener("click", () => spotlights[Number(el.dataset.spot)].action());
    });

    root.querySelectorAll(".bar-row").forEach((el) => {
      el.addEventListener("click", () => {
        state.faultKind = ""; state.faultSearch = ""; state.faultVerdict = "";
        navigate("faults", { scope: "genuine", materia: el.dataset.domain });
      });
    });
  }

  /* -------------------- FAULT EXPLORER VIEW -------------------- */
  async function getFaultDataset(scope) {
    if (scope === "genuine") {
      const all = await loadData("faults_national_proved.json");
      return all.filter((f) => f.verdict === "confirmed_genuine");
    }
    if (scope === "compilation") {
      const all = await loadData("faults_national_proved.json");
      return all.filter((f) => f.verdict === "official_compilation_defect");
    }
    if (scope === "proved") {
      return await loadData("faults_national_proved.json");
    }
    if (scope === "banking") {
      return await loadData("faults_banking.json");
    }
    if (scope === "outdated") {
      return await loadData("faults_national_outdated.json");
    }
    return await loadData("faults_national_proved.json");
  }

  async function renderFaults(openId = null) {
    const dataset = await getFaultDataset(state.faultScope);
    const materias = Array.from(new Set(dataset.map((f) => f.materia))).sort();
    const kinds = Array.from(new Set(dataset.map((f) => f.kind))).sort();
    const verdicts = Array.from(new Set(dataset.map((f) => f.verdict))).sort();

    // Filter
    const q = state.faultSearch.trim().toLowerCase();
    let list = dataset.filter((f) => {
      if (state.faultMateria && f.materia !== state.faultMateria) return false;
      if (state.faultKind && f.kind !== state.faultKind) return false;
      if (state.faultVerdict && f.verdict !== state.faultVerdict) return false;
      if (q) {
        const hay = `${f.id} ${f.law} ${f.title} ${f.materia} art ${f.art_num} ${f.note} ${f.words} ${f.reason || ""}`.toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    });

    // Sort
    list = list.slice().sort((a, b) => {
      if (state.faultSort === "law") return a.title.localeCompare(b.title) || Number(a.art_num) - Number(b.art_num);
      if (state.faultSort === "kind") return a.kind.localeCompare(b.kind) || a.title.localeCompare(b.title);
      if (state.faultSort === "art") return (parseInt(a.art_num, 10) || 0) - (parseInt(b.art_num, 10) || 0);
      return a.materia.localeCompare(b.materia) || a.title.localeCompare(b.title);
    });

    state.filteredFaults = list;
    const totalPages = Math.max(1, Math.ceil(list.length / state.faultPageSize));
    if (state.faultPage > totalPages) state.faultPage = 1;
    const startIdx = (state.faultPage - 1) * state.faultPageSize;
    const pageRows = list.slice(startIdx, startIdx + state.faultPageSize);

    const scopes = [
      { id: "genuine", label: t("scopeGenuine"), count: "206" },
      { id: "proved", label: t("scopeProved"), count: "532" },
      { id: "compilation", label: t("scopeCompilation"), count: "115" },
      { id: "banking", label: t("scopeBanking"), count: "123" },
      { id: "outdated", label: t("scopeOutdated"), count: "769" },
    ];

    root.innerHTML = `
      <div class="section-header">
        <div>
          <h1 class="section-title">${esc(t("feTitle"))}</h1>
          <p class="section-desc">${t("feDesc")}</p>
        </div>
        <button class="btn-ghost" id="btn-export-csv">${esc(t("exportCsv", { n: fmtNum(list.length) }))}</button>
      </div>

      <div class="scope-tabs">
        ${scopes.map((s) => `
          <button class="scope-btn ${state.faultScope === s.id ? "active" : ""}" data-scope="${s.id}">
            ${esc(s.label)} <span class="scope-count">${s.count}</span>
          </button>
        `).join("")}
      </div>

      <div class="filter-bar">
        <input type="search" id="fault-search" class="input search-input" placeholder="${esc(t("searchFaultsPh"))}" value="${esc(state.faultSearch)}" />
        <select id="fault-materia" class="select">
          <option value="">${esc(t("allDomains", { n: materias.length }))}</option>
          ${materias.map((m) => `<option value="${esc(m)}" ${state.faultMateria === m ? "selected" : ""}>${esc(m)}</option>`).join("")}
        </select>
        <select id="fault-kind" class="select">
          <option value="">${esc(t("allKinds"))}</option>
          ${kinds.map((k) => `<option value="${esc(k)}" ${state.faultKind === k ? "selected" : ""}>${esc(I18N.kindLabel(k))}</option>`).join("")}
        </select>
        ${verdicts.length > 1 ? `
          <select id="fault-verdict" class="select">
            <option value="">${esc(t("allVerdicts"))}</option>
            ${verdicts.map((v) => `<option value="${esc(v)}" ${state.faultVerdict === v ? "selected" : ""}>${esc(I18N.verdictLabel(v))}</option>`).join("")}
          </select>
        ` : ""}
        <select id="fault-sort" class="select">
          <option value="materia" ${state.faultSort === "materia" ? "selected" : ""}>${esc(t("sortDomain"))}</option>
          <option value="law" ${state.faultSort === "law" ? "selected" : ""}>${esc(t("sortLaw"))}</option>
          <option value="kind" ${state.faultSort === "kind" ? "selected" : ""}>${esc(t("sortKind"))}</option>
          <option value="art" ${state.faultSort === "art" ? "selected" : ""}>${esc(t("sortArt"))}</option>
        </select>
        ${(state.faultSearch || state.faultMateria || state.faultKind || state.faultVerdict) ? `
          <button class="btn-ghost btn-sm" id="fault-reset">${esc(t("resetBtn"))}</button>
        ` : ""}
      </div>

      <div class="table-wrap">
        ${pageRows.length === 0 ? `<div class="empty-state">${esc(t("noFaults"))}</div>` : `
          <table class="data-table">
            <thead>
              <tr>
                <th>${esc(t("colStatuteArt"))}</th>
                <th>${esc(t("colDomain"))}</th>
                <th>${esc(t("colKind"))}</th>
                <th>${esc(t("colVerdict"))}</th>
                <th>${esc(t("colFinding"))}</th>
              </tr>
            </thead>
            <tbody>
              ${pageRows.map((f, i) => {
                const absIdx = startIdx + i;
                return `
                  <tr data-idx="${absIdx}" class="${absIdx === state.activeFaultIdx ? "selected" : ""}">
                    <td style="min-width:230px;">
                      <div class="statute-cell-title">${esc(f.title)}</div>
                      <div class="statute-cell-meta">${esc(f.law)} · Art. ${esc(f.art_num)} ${f.proved ? "· ✓ Lean" : ""}</div>
                    </td>
                    <td><span class="badge badge-blue">${esc(f.materia)}</span></td>
                    <td>${badgeKind(f.kind)}</td>
                    <td>${badgeVerdict(f.verdict)}</td>
                    <td>
                      <div style="font-weight:500;margin-bottom:3px;">${esc(f.note)}</div>
                      <div class="quote-preview">${esc(f.raw_evidence || f.words)}</div>
                    </td>
                  </tr>
                `;
              }).join("")}
            </tbody>
          </table>
          <div class="pagination">
            <div>${t("showingFaults", { a: startIdx + 1, b: Math.min(startIdx + state.faultPageSize, list.length), total: fmtNum(list.length) })}</div>
            <div class="chip-row">
              <button class="btn-ghost btn-sm" id="pg-prev" ${state.faultPage <= 1 ? "disabled" : ""}>${esc(t("pagePrev"))}</button>
              <span>${esc(t("pageLabel", { page: state.faultPage, total: totalPages }))}</span>
              <button class="btn-ghost btn-sm" id="pg-next" ${state.faultPage >= totalPages ? "disabled" : ""}>${esc(t("pageNext"))}</button>
            </div>
          </div>
        `}
      </div>
    `;

    // Bind events
    root.querySelectorAll(".scope-btn").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.faultScope = btn.dataset.scope;
        state.faultPage = 1;
        state.faultVerdict = "";
        state.faultMateria = "";
        state.faultKind = "";
        renderFaults();
      });
    });

    const searchInput = document.getElementById("fault-search");
    let debounceTimer;
    searchInput.addEventListener("input", () => {
      clearTimeout(debounceTimer);
      debounceTimer = setTimeout(() => {
        state.faultSearch = searchInput.value;
        state.faultPage = 1;
        renderFaults();
        const el = document.getElementById("fault-search");
        if (el) { el.focus(); el.setSelectionRange(el.value.length, el.value.length); }
      }, 150);
    });

    document.getElementById("fault-materia").addEventListener("change", (e) => {
      state.faultMateria = e.target.value; state.faultPage = 1; renderFaults();
    });
    document.getElementById("fault-kind").addEventListener("change", (e) => {
      state.faultKind = e.target.value; state.faultPage = 1; renderFaults();
    });
    const verdictEl = document.getElementById("fault-verdict");
    if (verdictEl) {
      verdictEl.addEventListener("change", (e) => {
        state.faultVerdict = e.target.value; state.faultPage = 1; renderFaults();
      });
    }
    document.getElementById("fault-sort").addEventListener("change", (e) => {
      state.faultSort = e.target.value; state.faultPage = 1; renderFaults();
    });

    const resetBtn = document.getElementById("fault-reset");
    if (resetBtn) {
      resetBtn.addEventListener("click", () => {
        state.faultSearch = ""; state.faultMateria = ""; state.faultKind = ""; state.faultVerdict = ""; state.faultPage = 1;
        renderFaults();
      });
    }

    const prevBtn = document.getElementById("pg-prev");
    const nextBtn = document.getElementById("pg-next");
    if (prevBtn) prevBtn.addEventListener("click", () => { state.faultPage--; renderFaults(); window.scrollTo(0, 0); });
    if (nextBtn) nextBtn.addEventListener("click", () => { state.faultPage++; renderFaults(); window.scrollTo(0, 0); });

    document.getElementById("btn-export-csv").addEventListener("click", () => exportFilteredCsv(list));

    root.querySelectorAll("tbody tr[data-idx]").forEach((tr) => {
      tr.addEventListener("click", () => openFaultDrawer(Number(tr.dataset.idx)));
    });

    if (openId) {
      const idx = list.findIndex((f) => f.id === openId);
      if (idx !== -1) openFaultDrawer(idx);
    }
  }

  function exportFilteredCsv(rows) {
    const cols = ["id", "suite", "materia", "law", "title", "art_num", "kind", "verdict", "proved", "note", "reason", "words", "pdf_url"];
    const escapeCsv = (v) => `"${String(v ?? "").replace(/"/g, '""')}"`;
    const lines = [cols.join(",")].concat(rows.map((r) => cols.map((c) => escapeCsv(r[c])).join(",")));
    const blob = new Blob([lines.join("\n")], { type: "text/csv;charset=utf-8;" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = `el-salvador-laws-${state.faultScope}-faults.csv`;
    a.click();
    URL.revokeObjectURL(url);
    showToast(t("exportedCsvToast", { n: rows.length }));
  }

  function openFaultDrawer(idx) {
    const list = state.filteredFaults;
    if (idx < 0 || idx >= list.length) return;
    state.activeFaultIdx = idx;
    const f = list[idx];

    drawerBadges.innerHTML = `
      ${badgeVerdict(f.verdict)}
      ${badgeKind(f.kind)}
      ${f.proved ? `<span class="badge badge-green">${esc(t("leanProvedBadge"))}</span>` : `<span class="badge badge-slate">${esc(t("heuristicBadge"))}</span>`}
    `;

    const shareUrl = `${location.origin}${location.pathname}#faults?scope=${encodeURIComponent(state.faultScope)}&id=${encodeURIComponent(f.id)}`;

    drawerBody.innerHTML = `
      <div>
        <h2 class="drawer-title">${esc(f.title)}</h2>
        <div style="margin-top:4px;color:var(--text-muted);font-family:var(--font-mono);font-size:12.5px;">
          ${esc(f.id)} · ${esc(f.law)} · Art. ${esc(f.art_num)}
        </div>
      </div>

      <div class="drawer-kv">
        <div><div class="drawer-kv-label">${esc(t("kvDomain"))}</div><div class="drawer-kv-val">${esc(f.materia)}</div></div>
        <div><div class="drawer-kv-label">${esc(t("kvArticle"))}</div><div class="drawer-kv-val">Art. ${esc(f.art_num)}</div></div>
        <div><div class="drawer-kv-label">${esc(t("kvDate"))}</div><div class="drawer-kv-val">${esc(f.fecha_do || f.decreto || "Vigente")}</div></div>
        <div><div class="drawer-kv-label">${esc(t("kvFamily"))}</div><div class="drawer-kv-val">${esc(f.family)}</div></div>
      </div>

      <div class="drawer-box">
        <div class="drawer-box-title"><span>${esc(t("boxSummary"))}</span></div>
        <div style="font-weight:600;margin-bottom:6px;">${esc(f.note)}</div>
        ${f.reason ? `<div style="font-size:13px;color:var(--text-secondary);"><strong>${esc(t("triageLabel"))}</strong> ${esc(f.reason)}</div>` : ""}
      </div>

      <div class="drawer-box">
        <div class="drawer-box-title"><span>${esc(t("boxEvidence"))}</span></div>
        <p class="drawer-quote">“${esc(f.raw_evidence || f.words)}”</p>
      </div>

      ${f.lean ? `
        <div>
          <div class="drawer-box-title">
            <span>${esc(t("boxLeanProof"))} (<code>${esc(f.lean.file)}:${f.lean.start_line}</code>)</span>
            <button class="btn-ghost btn-sm" id="btn-copy-lean">${esc(t("copyLean"))}</button>
          </div>
          <pre class="lean-code">${highlightLean(f.lean.snippet)}</pre>
        </div>
      ` : ""}

      <div class="drawer-actions">
        ${f.lean ? `<a class="btn" href="${esc(f.lean.github_url)}" target="_blank" rel="noopener">${esc(t("viewGithub"))}</a>` : ""}
        ${f.pdf_url ? `<a class="btn-ghost" href="${esc(f.pdf_url)}" target="_blank" rel="noopener">${esc(t("openPdf"))}</a>` : ""}
        ${f.statute_lean_url ? `<a class="btn-ghost" href="${esc(f.statute_lean_url)}" target="_blank" rel="noopener">${esc(t("leanModule"))}</a>` : ""}
        <button class="btn-ghost" id="btn-copy-link">${esc(t("copyPermalink"))}</button>
      </div>
    `;

    document.getElementById("drawer-prev").disabled = idx <= 0;
    document.getElementById("drawer-next").disabled = idx >= list.length - 1;

    const copyLean = document.getElementById("btn-copy-lean");
    if (copyLean) {
      copyLean.addEventListener("click", () => {
        navigator.clipboard?.writeText(f.lean.snippet);
        showToast(t("copiedLean"));
      });
    }
    document.getElementById("btn-copy-link").addEventListener("click", () => {
      navigator.clipboard?.writeText(shareUrl);
      showToast(t("copiedLink"));
    });

    drawerBackdrop.hidden = false;
    drawer.classList.add("open");
    drawer.setAttribute("aria-hidden", "false");

    root.querySelectorAll("tbody tr").forEach((tr) => {
      tr.classList.toggle("selected", Number(tr.dataset.idx) === idx);
    });
  }

  function closeFaultDrawer() {
    drawer.classList.remove("open");
    drawer.setAttribute("aria-hidden", "true");
    drawerBackdrop.hidden = true;
    state.activeFaultIdx = -1;
    root.querySelectorAll("tbody tr.selected").forEach((tr) => tr.classList.remove("selected"));
  }

  /* -------------------- SEMANTIC PROOFS & INTERACTIVE PLAYGROUNDS -------------------- */
  function renderBankingOutputHTML() {
    const fp = state.bankFp;
    const rwa = state.bankRwa;
    const pas = state.bankPasivos;
    const minCap = state.bankMinCap;
    const commReq = Math.max(Math.ceil(0.12 * rwa), Math.ceil(0.07 * pas), minCap);
    const rwaPct = rwa > 0 ? (fp / rwa * 100) : 0;
    const literalTrigger = (100 * commReq) < (12 * rwa);
    const intendedTrigger = (100 * fp) < (12 * rwa);
    const commSolvent = (100 * fp >= 12 * rwa) && (100 * fp >= 7 * pas) && (fp >= minCap);
    const invSolvent = (100 * fp >= 8 * rwa) && (100 * fp >= 7 * pas) && (fp >= 50);
    const levDominates = (12 * rwa <= 7 * pas);

    return `
      <h3 class="card-title">${esc(t("pgBankOutTitle"))}</h3>
      <div class="drawer-box" style="margin-bottom:10px;">
        <div class="drawer-box-title"><span>${esc(t("pgBankVacTitle"))}</span></div>
        <div style="font-size:13px;">
          <code>requiredFP = $${commReq}M</code> → Ratio <code>${(commReq / rwa * 100).toFixed(1)}% &lt; 12%</code>:
          <strong style="color:var(--red);">${literalTrigger ? "TRUE" : (I18N.getLang() === "es" ? "FALSO (¡JAMÁS SE ACTIVA!)" : "FALSE (NEVER TRIGGERS!)")}</strong>
        </div>
        <div style="font-size:12px;color:var(--text-muted);margin-top:4px;">${t("pgBankVacNote")}</div>
      </div>
      <div class="drawer-box" style="margin-bottom:10px;">
        <div class="drawer-box-title"><span>${esc(t("pgBankFixTitle"))}</span></div>
        <div style="font-size:13px;">
          <code>actualFP = $${fp}M</code> → Ratio <code>${rwaPct.toFixed(1)}% &lt; 12%</code>:
          ${intendedTrigger
            ? `<span class="badge badge-red">${I18N.getLang() === "es" ? "⚠ SE ACTIVA RECUPERACIÓN" : "⚠ RECOVERY TRIGGER FIRES"}</span>`
            : `<span class="badge badge-green">${I18N.getLang() === "es" ? "✓ Sobre el umbral del 12%" : "✓ Above 12% Threshold"}</span>`}
        </div>
      </div>
      <div class="drawer-box">
        <div class="drawer-box-title"><span>${esc(t("pgBankRegTitle"))}</span></div>
        <div class="chip-row" style="margin-bottom:6px;">
          <span class="badge ${commSolvent ? "badge-green" : "badge-red"}">LB Art. 41 (12%): ${commSolvent ? (I18N.getLang() === "es" ? "SOLVENTE" : "SOLVENT") : (I18N.getLang() === "es" ? "INCUMPLE" : "FAILS")}</span>
          <span class="badge ${invSolvent ? "badge-green" : "badge-red"}">LBI Art. 24 (8%, $50M): ${invSolvent ? (I18N.getLang() === "es" ? "SOLVENTE" : "SOLVENT") : (I18N.getLang() === "es" ? "INCUMPLE" : "FAILS")}</span>
        </div>
        <div style="font-size:12.5px;color:var(--text-secondary);">
          ${I18N.getLang() === "es" ? "Dominancia de apalancamiento" : "Leverage Dominance"} (<code>12·RWA ≤ 7·Pasivos</code>): <strong>${levDominates
            ? (I18N.getLang() === "es" ? "Activa (el piso del 7% domina al 12% RWA)" : "Active (7% leverage floor dominates 12% RWA)")
            : (I18N.getLang() === "es" ? "Inactiva (el 12% RWA es la cota estricta)" : "Inactive (12% RWA is the stricter bound)")}</strong>
        </div>
      </div>
    `;
  }

  function fmtUsd(cents) {
    return "$" + (cents / 100).toLocaleString("en-US", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  }

  function calcLirArt37(cents, repaired) {
    if (cents <= 660000) return 0;
    if (cents <= 914286) return Math.floor((10 * (cents - 660000)) / 100) + (repaired ? 0 : 21212);
    if (cents <= 2285714) return Math.floor((20 * (cents - 914286)) / 100) + (repaired ? 25428 : 72000);
    return Math.floor((30 * (cents - 2285714)) / 100) + (repaired ? 299714 : 346286);
  }

  function renderTaxCliffOutputHTML() {
    const c = state.taxCents;
    const isCorp = c >= 14900000;
    if (isCorp) {
      const tax = c <= 15000000 ? Math.floor(25 * c / 100) : Math.floor(30 * c / 100);
      const net = c - tax;
      const baseTax = Math.floor(25 * 15000000 / 100);
      const baseNet = 15000000 - baseTax;
      const worse = c > 15000000 && net < baseNet;
      return `
        <h3 class="card-title">${esc(t("pgTaxCorpTitle"))}</h3>
        <div class="drawer-box" style="margin-bottom:10px;">
          <div class="drawer-box-title"><span>${fmtUsd(c)} (${c <= 15000000 ? "25%" : "30% total"})</span></div>
          <div style="font-size:14px;">
            ${esc(t("pgTaxDue"))} <strong>${fmtUsd(tax)}</strong> · ${esc(t("pgTaxNet"))} <strong style="color:${worse ? "var(--red)" : "var(--green)"};">${fmtUsd(net)}</strong>
          </div>
          ${worse ? `<div style="margin-top:6px;color:var(--red);font-weight:700;">${esc(t("pgTaxCorpCliff", { over: fmtUsd(c - 15000000), loss: fmtUsd(baseNet - net) }))}</div>` : ""}
        </div>
      `;
    }
    const taxEnacted = calcLirArt37(c, false);
    const netEnacted = c - taxEnacted;
    const taxRepaired = calcLirArt37(c, true);
    const netRepaired = c - taxRepaired;
    const prevEnactedNet = (c > 0) ? ((c - 1) - calcLirArt37(c - 1, false)) : 0;
    const cliffDrop = (!state.taxRepaired && c > 0 && netEnacted < prevEnactedNet);
    const activeTax = state.taxRepaired ? taxRepaired : taxEnacted;
    const activeNet = state.taxRepaired ? netRepaired : netEnacted;
    return `
      <h3 class="card-title">${esc(state.taxRepaired ? t("pgTaxRepairedTitle") : t("pgTaxEnactedTitle"))}</h3>
      <div class="drawer-box" style="margin-bottom:10px;">
        <div class="drawer-box-title"><span>${esc(t("pgTaxIncome"))}: ${fmtUsd(c)}</span></div>
        <div style="font-size:15px;">
          ${esc(t("pgTaxDue"))} <strong>${fmtUsd(activeTax)}</strong> · ${esc(t("pgTaxNet"))} <strong style="color:${cliffDrop ? "var(--red)" : "var(--green)"};">${fmtUsd(activeNet)}</strong>
        </div>
        ${cliffDrop ? `
          <div style="margin-top:8px;color:var(--red);font-weight:700;font-size:13.5px;">
            ${esc(t("pgTaxCliffAlert", { prev: fmtUsd(c - 1), cur: fmtUsd(c), drop: fmtUsd(prevEnactedNet - netEnacted) }))}
          </div>
        ` : state.taxRepaired ? `
          <div style="margin-top:8px;color:var(--green);font-weight:700;font-size:13px;">
            ${t("pgTaxRepairedOk", { save: fmtUsd(Math.max(0, taxEnacted - taxRepaired)) })}
          </div>
        ` : `
          <div style="margin-top:6px;font-size:12.5px;color:var(--text-secondary);">${t("pgTaxHint")}</div>
        `}
      </div>
      <div class="drawer-box">
        <div class="drawer-box-title"><span>${esc(t("pgTaxSideBySide"))}</span></div>
        <div style="font-size:12.8px;">
          ${esc(t("pgTaxEnactedRow"))} <strong>${fmtUsd(taxEnacted)}</strong> (${fmtUsd(netEnacted)})<br/>
          ${esc(t("pgTaxRepairedRow"))} <strong>${fmtUsd(taxRepaired)}</strong> (${fmtUsd(netRepaired)})
        </div>
      </div>
    `;
  }

  function renderPenalArt66OutputHTML() {
    const isEs = I18N.getLang() === "es";
    if (state.penalPerpetual) {
      return `
        <h3 class="card-title">${esc(t("pgPenalPerpTitle"))}</h3>
        <div class="drawer-box" style="margin-bottom:8px;">
          <span class="badge badge-green">✓ Art. 68 ${isEs ? "Tentativa" : "Attempt"}</span> → Art. 92-B: <strong>${isEs ? "15–30 años" : "15–30 years"}</strong>
        </div>
        <div class="drawer-box" style="margin-bottom:8px;">
          <span class="badge badge-green">✓ Art. 66 ${isEs ? "Cómplice Necesario" : "Necessary Accomplice"}</span> → <strong>Prisión perpetua</strong>
        </div>
        <div class="drawer-box" style="margin-bottom:8px;border-color:var(--red-border);background:var(--red-bg);">
          <span class="badge badge-red">⚠ Art. 66 ${isEs ? "Cómplice No Necesario (Art. 36 nº 2)" : "Non-Necessary Accomplice (Art. 36(2))"}</span> → <strong>${isEs ? "INDEFINIDO" : "UNDEFINED"} (<code>none</code>)</strong>
        </div>
        <div class="drawer-box" style="border-color:var(--red-border);background:var(--red-bg);">
          <span class="badge badge-red">⚠ Art. 69 ${isEs ? "Error Vencible" : "Avoidable Mistake (Error Vencible)"}</span> → <strong>${isEs ? "INDEFINIDO" : "UNDEFINED"} (<code>none</code>)</strong>
        </div>
      `;
    }
    const lo = state.penalMinYr;
    const hi = Math.max(lo, state.penalMaxYr);
    const necHi = (2 * hi / 3);
    const nonNecHi = (hi / 2);
    const necEmpty = 2 * hi < 3 * lo;
    const nonNecEmpty = hi < 2 * lo;
    const unit = isEs ? "años" : "yr";
    return `
      <h3 class="card-title">${esc(t("pgPenalResTitle", { lo, hi }))}</h3>
      <div class="drawer-box" style="margin-bottom:10px;${necEmpty ? "border-color:var(--red-border);background:var(--red-bg);" : ""}">
        <div class="drawer-box-title"><span>${esc(t("pgPenalNecTitle"))}</span></div>
        <div style="font-size:14px;">
          ${esc(t("pgPenalComputed"))} <strong>[${lo} ${unit}, ${necHi.toFixed(2)} ${unit}]</strong> →
          ${necEmpty
            ? `<span class="badge badge-red">${esc(t("pgPenalEmpty"))}</span>`
            : `<span class="badge badge-green">${esc(t("pgPenalOk"))}</span>`}
        </div>
      </div>
      <div class="drawer-box" style="${nonNecEmpty ? "border-color:var(--red-border);background:var(--red-bg);" : ""}">
        <div class="drawer-box-title"><span>${esc(t("pgPenalNonNecTitle"))}</span></div>
        <div style="font-size:14px;">
          ${esc(t("pgPenalComputed"))} <strong>[${lo} ${unit}, ${nonNecHi.toFixed(2)} ${unit}]</strong> →
          ${nonNecEmpty
            ? `<span class="badge badge-red">${esc(t("pgPenalEmpty"))}</span>`
            : `<span class="badge badge-green">${esc(t("pgPenalOk"))}</span>`}
        </div>
      </div>
    `;
  }

  function renderFosoOutputHTML() {
    const isEs = I18N.getLang() === "es";
    const sm = Number(state.fosoSm);
    const isMicro = sm <= 50.0;
    const isPeq = sm >= 51.0 && sm <= 112.0;
    const isGap = sm > 50.0 && sm < 51.0;
    return `
      <h3 class="card-title">${esc(t("pgFosoOutTitle"))}</h3>
      <div class="number-line" aria-label="FOSOFAMILIA credit brackets">
        <div class="nl-seg nl-micro" style="width:36%;">≤ 50 SM: Micro</div>
        <div class="nl-seg nl-gap" style="width:14%;">(50, 51) ${isEs ? "VACÍO" : "GAP"}</div>
        <div class="nl-seg nl-peq" style="width:40%;">51–112 SM: Pequeña</div>
        <div class="nl-seg nl-out" style="width:10%;">&gt;112</div>
      </div>
      <div class="drawer-box">
        ${isGap ? `
          <div style="color:var(--red);font-weight:700;font-size:15px;">⚠ ${isEs ? "ZONA MUERTA LEGAL DETECTADA" : "STATUTORY DEAD ZONE DETECTED"} (${sm.toFixed(1)} SM)</div>
          <p style="margin:6px 0 0;font-size:13px;color:var(--text-secondary);">
            <code>fosofamiliaMicro = false</code> ∧ <code>fosofamiliaPequena = false</code>. ${isEs ? "No encaja en ningún tramo de la Ley FOSOFAMILIA Art. 2." : "Matches neither statutory bracket in Ley FOSOFAMILIA Art. 2!"}
          </p>
        ` : isMicro ? `
          <div style="color:var(--green);font-weight:700;font-size:15px;">✓ Microempresa (${sm.toFixed(1)} SM ≤ 50 SM)</div>
          <p style="margin:6px 0 0;font-size:13px;color:var(--text-secondary);">${isEs ? "Califica en el tramo de microempresa (Art. 2)." : "Qualifies under the microempresa bracket of Ley FOSOFAMILIA Art. 2."}</p>
        ` : isPeq ? `
          <div style="color:var(--accent);font-weight:700;font-size:15px;">✓ Pequeña Empresa (51 ≤ ${sm.toFixed(1)} SM ≤ 112 SM)</div>
          <p style="margin:6px 0 0;font-size:13px;color:var(--text-secondary);">${isEs ? "Califica en el tramo de pequeña empresa (Art. 2)." : "Qualifies under the pequeña empresa bracket of Ley FOSOFAMILIA Art. 2."}</p>
        ` : `
          <div style="font-weight:700;font-size:15px;">${isEs ? "Fuera del techo FOSOFAMILIA" : "Outside FOSOFAMILIA Ceiling"} (${sm.toFixed(1)} SM &gt; 112 SM)</div>
        `}
      </div>
    `;
  }

  function renderPlaygroundHTML() {
    const isEs = I18N.getLang() === "es";
    if (state.pgTab === "bill_lint") {
      const refs = [
        { key: "lb13", site: "LB Art. 13", quote: "“excepto lo dispuesto en los Artículos 10, 11, 12 y 125 de esta Ley”", edit: isEs ? "Suprimir «10,» → «Artículos 11, 12 y 125 de esta Ley»" : "Remove ‘10,’ → “Artículos 11, 12 y 125 de esta Ley”" },
        { key: "lb189_1", site: "LB Art. 189 (inc. 1)", quote: "“con infracción a las disposiciones de los Artículos 10, 11 y 12 de esta Ley”", edit: isEs ? "Suprimir «10,» → «Artículos 11 y 12 de esta Ley»" : "Remove ‘10,’ → “Artículos 11 y 12 de esta Ley”" },
        { key: "lb189_2", site: "LB Art. 189 (inc. 2)", quote: "“causales que, según los Artículos 10 y 11 impiden adquirir acciones”", edit: isEs ? "Cambiar a «según el Artículo 11 impiden adquirir acciones»" : "Change to “según el Artículo 11 impiden adquirir acciones”" },
        { key: "lbcsac157", site: isEs ? "LBCSAC Art. 157 (¡Otra Ley!)" : "LBCSAC Art. 157 (Cross-Statute!)", quote: "“completar el 51% de propiedad de las acciones contemplado en el artículo 10 de la Ley de Bancos”", edit: isEs ? "Derogar excepción del 51% que cita al Art. 10 de la Ley de Bancos" : "Delete obsolete 51% foreign-foundation exception referencing LB Art. 10" },
      ];
      const remaining = refs.filter((r) => !state.billFixes[r.key]);
      return `
        <div class="pg-grid">
          <div>
            <h3 class="card-title">${t("pgBillTitle")}</h3>
            <p class="card-subtitle">${t("pgBillSub")}</p>
            <div class="check-list">
              ${refs.map((r) => `
                <label class="check-card">
                  <input type="checkbox" data-billfix="${r.key}" ${state.billFixes[r.key] ? "checked" : ""} />
                  <div>
                    <div style="font-weight:700;font-size:13.5px;">${isEs ? "Reforma concordante" : "Conforming edit"}: ${esc(r.site)}</div>
                    <div style="font-size:12.5px;color:var(--text-secondary);">${esc(r.edit)}</div>
                  </div>
                </label>
              `).join("")}
            </div>
            <div class="chip-row" style="margin-top:12px;">
              <button class="btn-ghost btn-sm" id="pg-bill-none">${esc(t("pgBillNone"))}</button>
              <button class="btn btn-sm" id="pg-bill-all">${esc(t("pgBillAll"))}</button>
            </div>
          </div>
          <div>
            <h3 class="card-title">${t("pgBillOutTitle")}</h3>
            <p class="card-subtitle">${isEs ? "Estado" : "Status"}: ${remaining.length === 0
              ? `<span class="badge badge-green">✓ revised_bill_clean : lintBill = []</span>`
              : `<span class="badge badge-red">${remaining.length} ${isEs ? "Referencias Rotas" : "Broken Reference" + (remaining.length > 1 ? "s" : "")}</span>`}</p>
            <div class="lint-output">
              ${remaining.length === 0 ? `
                <div class="lint-clean">
                  ✓ lintBill revisedBill = []<br/>
                  <span style="font-weight:400;font-size:12.5px;">${esc(t("pgBillCleanSub"))}</span>
                </div>
              ` : remaining.map((r) => `
                <div class="lint-item">
                  <strong>refToDerogated</strong> · <code>${esc(r.site)} → LB/10 (DEROGADO)</code><br/>
                  <span style="color:var(--text-secondary);">${esc(r.quote)}</span>
                </div>
              `).join("")}
            </div>
          </div>
        </div>
      `;
    }

    if (state.pgTab === "banking_solvency") {
      const fp = state.bankFp;
      const rwa = state.bankRwa;
      const pas = state.bankPasivos;
      const rwaPct = rwa > 0 ? (fp / rwa * 100) : 0;
      const levPct = pas > 0 ? (fp / pas * 100) : 0;

      return `
        <div class="pg-grid">
          <div>
            <h3 class="card-title">${esc(t("pgBankTitle"))}</h3>
            <p class="card-subtitle">${t("pgBankSub")}</p>
            <div class="slider-group">
              <div class="slider-head"><span>${isEs ? "Fondo Patrimonial Real" : "Actual Fondo Patrimonial"}</span><span id="val-fp">$${fp}M</span></div>
              <input type="range" id="sl-fp" min="5" max="150" step="1" value="${fp}" />
            </div>
            <div class="slider-group">
              <div class="slider-head"><span>${isEs ? "Activos Ponderados (RWA)" : "Risk-Weighted Assets (RWA)"}</span><span id="val-rwa">$${rwa}M (Ratio: ${rwaPct.toFixed(1)}%)</span></div>
              <input type="range" id="sl-rwa" min="100" max="1000" step="10" value="${rwa}" />
            </div>
            <div class="slider-group">
              <div class="slider-head"><span>${isEs ? "Pasivos Totales y Contingencias" : "Total Liabilities & Contingencies"}</span><span id="val-pas">$${pas}M (Lev: ${levPct.toFixed(1)}%)</span></div>
              <input type="range" id="sl-pas" min="100" max="1200" step="10" value="${pas}" />
            </div>
            <div class="chip-row">
              <button class="btn-ghost btn-sm" id="preset-lbi">${isEs ? "Testigo LBI vs LB ($50M / $500M / $600M)" : "Preset: LBI vs LB Witness ($50M / $500M / $600M)"}</button>
              <button class="btn-ghost btn-sm" id="preset-crisis">${isEs ? "Banco Subcapitalizado ($15M / $500M)" : "Preset: Undercapitalized Bank ($15M / $500M)"}</button>
            </div>
          </div>
          <div id="pg-solvency-out">${renderBankingOutputHTML()}</div>
        </div>
      `;
    }

    if (state.pgTab === "tax_cliff") {
      return `
        <div class="pg-grid">
          <div>
            <h3 class="card-title">${t("pgTaxTitle")}</h3>
            <p class="card-subtitle">${t("pgTaxSub")}</p>
            <div class="chip-row" style="margin-bottom:12px;">
              <button class="btn-ghost btn-sm" data-taxc="660000">$6,600.00 (Tramo I)</button>
              <button class="btn btn-sm" data-taxc="660001">$6,600.01 (${isEs ? "¡Salto 1!" : "Cliff 1!"})</button>
              <button class="btn-ghost btn-sm" data-taxc="914286">$9,142.86 (Tramo II)</button>
              <button class="btn btn-sm" data-taxc="914287">$9,142.87 (${isEs ? "¡Salto 2!" : "Cliff 2!"})</button>
              <button class="btn-ghost btn-sm" data-taxc="15000000">Corp $150,000.00</button>
              <button class="btn btn-sm" data-taxc="15000001">Corp $150,000.01 (${isEs ? "¡Salto 3!" : "Cliff 3!"})</button>
            </div>
            <label class="check-card" style="margin-bottom:10px;">
              <input type="checkbox" id="cb-tax-repaired" ${state.taxRepaired ? "checked" : ""} />
              <div>
                <div style="font-weight:700;font-size:13.5px;">${esc(t("pgTaxFixTitle"))}</div>
                <div style="font-size:12.5px;color:var(--text-secondary);">${t("pgTaxFixSub")}</div>
              </div>
            </label>
          </div>
          <div id="pg-tax-out">${renderTaxCliffOutputHTML()}</div>
        </div>
      `;
    }

    if (state.pgTab === "penal_art66") {
      const unit = isEs ? "años" : "yr";
      return `
        <div class="pg-grid">
          <div>
            <h3 class="card-title">${esc(t("pgPenalTitle"))}</h3>
            <p class="card-subtitle">${t("pgPenalSub")}</p>
            <div class="chip-row" style="margin-bottom:12px;">
              <button class="btn btn-sm" data-penal="12,15,0">Art. 325 Peculado (12–15 ${unit})</button>
              <button class="btn btn-sm" data-penal="6,8,0">Art. 207 Hurto (6–8 ${unit})</button>
              <button class="btn-ghost btn-sm" data-penal="10,15,0">Art. 161 Agresión Sexual (10–15 ${unit})</button>
              <button class="btn-ghost btn-sm" data-penal="10,20,0">Art. 345 Agrupaciones (10–20 ${unit})</button>
              <button class="btn btn-sm" data-penal="0,0,1">Art. 128 Homicidio (Perpetua)</button>
            </div>
            <div class="slider-group">
              <div class="slider-head"><span>${esc(t("pgPenalMin"))}</span><span id="val-pmin">${state.penalMinYr} ${unit}</span></div>
              <input type="range" id="sl-pmin" min="1" max="30" step="1" value="${state.penalMinYr}" />
            </div>
            <div class="slider-group">
              <div class="slider-head"><span>${esc(t("pgPenalMax"))}</span><span id="val-pmax">${state.penalMaxYr} ${unit}</span></div>
              <input type="range" id="sl-pmax" min="2" max="60" step="1" value="${state.penalMaxYr}" />
            </div>
          </div>
          <div id="pg-penal-out">${renderPenalArt66OutputHTML()}</div>
        </div>
      `;
    }

    if (state.pgTab === "fosofamilia") {
      const sm = Number(state.fosoSm);
      return `
        <div class="pg-grid">
          <div>
            <h3 class="card-title">${esc(t("pgFosoTitle"))}</h3>
            <p class="card-subtitle">${t("pgFosoSub")}</p>
            <div class="slider-group">
              <div class="slider-head"><span>${isEs ? "Monto de Crédito Empresarial" : "Enterprise Credit Amount"}</span><span id="val-foso">${sm.toFixed(1)} SM</span></div>
              <input type="range" id="sl-foso" min="45" max="115" step="0.1" value="${sm.toFixed(1)}" />
            </div>
            <div class="chip-row">
              <button class="btn-ghost btn-sm" data-foso="50.0">50.0 SM (Micro)</button>
              <button class="btn btn-sm" data-foso="50.5">50.5 SM (${isEs ? "¡Zona Muerta!" : "Dead Zone!"})</button>
              <button class="btn-ghost btn-sm" data-foso="51.0">51.0 SM (Pequeña)</button>
              <button class="btn-ghost btn-sm" data-foso="112.0">112.0 SM (Pequeña Max)</button>
            </div>
          </div>
          <div id="pg-foso-out">${renderFosoOutputHTML()}</div>
        </div>
      `;
    }

    // datos_personales
    const lpdp = state.datosNatural;
    const cyber = state.datosPrivate;
    const conflict = lpdp !== cyber;
    return `
      <div class="pg-grid">
        <div>
          <h3 class="card-title">${esc(t("pgDatosTitle"))}</h3>
          <p class="card-subtitle">${t("pgDatosSub")}</p>
          <div style="margin-bottom:12px;">
            <div style="font-weight:600;font-size:13px;margin-bottom:6px;">${isEs ? "Sujeto del Dato" : "Data Subject"}</div>
            <div class="chip-row">
              <button class="${state.datosNatural ? "btn" : "btn-ghost"} btn-sm" id="dp-nat">${isEs ? "Persona Natural" : "Natural Person (Individual)"}</button>
              <button class="${!state.datosNatural ? "btn" : "btn-ghost"} btn-sm" id="dp-leg">${isEs ? "Persona Jurídica (Empresa)" : "Legal Entity (Corporation)"}</button>
            </div>
          </div>
          <div style="margin-bottom:14px;">
            <div style="font-weight:600;font-size:13px;margin-bottom:6px;">${isEs ? "Naturaleza de la Información" : "Information Visibility"}</div>
            <div class="chip-row">
              <button class="${!state.datosPrivate ? "btn" : "btn-ghost"} btn-sm" id="dp-pub">${isEs ? "Información Pública / Accesible" : "Public / Accessible Info"}</button>
              <button class="${state.datosPrivate ? "btn" : "btn-ghost"} btn-sm" id="dp-priv">${isEs ? "Información Privada / Restringida" : "Private / Restricted Info"}</button>
            </div>
          </div>
          <div class="drawer-box">
            <div style="font-weight:700;margin-bottom:4px;color:${conflict ? "var(--red)" : "var(--green)"};">
              ${conflict ? (isEs ? "⚠ CONFLICTO DE ALCANCE LEGAL" : "⚠ STATUTORY SCOPE CONFLICT") : (isEs ? "✓ Ambas Leyes Coinciden" : "✓ Statutes Agree on This Case")}
            </div>
            <div style="font-size:13px;">
              <strong>LPDP Art. 4 (2024) &amp; Firma Electrónica:</strong> ${lpdp ? (isEs ? "Protegido (true)" : "Protected (true)") : (isEs ? "Excluido (false)" : "Excluded (false)")}<br/>
              <strong>Ley de Delitos Informáticos Art. 3(m):</strong> ${cyber ? (isEs ? "Protegido (true)" : "Protected (true)") : (isEs ? "Excluido (false)" : "Excluded (false)")}
            </div>
          </div>
        </div>
        <div>
          <h3 class="card-title">${esc(t("pgDatosMatrixTitle"))}</h3>
          <table class="matrix-table">
            <thead>
              <tr>
                <th>${isEs ? "Dato Identificable" : "Identifiable Data Item"}</th>
                <th>LPDP Art. 4 (2024)</th>
                <th>Delitos Inf. Art. 3(m)</th>
                <th>${isEs ? "Resultado" : "Outcome"}</th>
              </tr>
            </thead>
            <tbody>
              <tr class="matrix-agree">
                <td>${isEs ? "Persona Natural · Privado" : "Natural Person · Private"}</td>
                <td><strong>true</strong></td>
                <td><strong>true</strong></td>
                <td>${isEs ? "Coincide" : "Agree"}</td>
              </tr>
              <tr class="matrix-conflict">
                <td><strong>${isEs ? "Persona Natural · Público" : "Natural Person · Public"}</strong></td>
                <td><strong>true</strong></td>
                <td><strong>false</strong></td>
                <td><strong>${isEs ? "Conflicto (Testigo 1)" : "Witness 1 Conflict"}</strong></td>
              </tr>
              <tr class="matrix-conflict">
                <td><strong>${isEs ? "Persona Jurídica · Privado" : "Legal Entity · Private"}</strong></td>
                <td><strong>false</strong></td>
                <td><strong>true</strong></td>
                <td><strong>${isEs ? "Conflicto (Testigo 2)" : "Witness 2 Conflict"}</strong></td>
              </tr>
              <tr class="matrix-agree">
                <td>${isEs ? "Persona Jurídica · Público" : "Legal Entity · Public"}</td>
                <td><strong>false</strong></td>
                <td><strong>false</strong></td>
                <td>${isEs ? "Coincide" : "Agree"}</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    `;
  }

  function syncBankingLive() {
    const rwaPct = state.bankRwa > 0 ? (state.bankFp / state.bankRwa * 100) : 0;
    const levPct = state.bankPasivos > 0 ? (state.bankFp / state.bankPasivos * 100) : 0;
    const elFp = document.getElementById("val-fp");
    const elRwa = document.getElementById("val-rwa");
    const elPas = document.getElementById("val-pas");
    const out = document.getElementById("pg-solvency-out");
    if (elFp) elFp.textContent = `$${state.bankFp}M`;
    if (elRwa) elRwa.textContent = `$${state.bankRwa}M (Ratio: ${rwaPct.toFixed(1)}%)`;
    if (elPas) elPas.textContent = `$${state.bankPasivos}M (Lev: ${levPct.toFixed(1)}%)`;
    if (out) out.innerHTML = renderBankingOutputHTML();
  }

  function syncFosoLive() {
    const elVal = document.getElementById("val-foso");
    const out = document.getElementById("pg-foso-out");
    if (elVal) elVal.textContent = `${Number(state.fosoSm).toFixed(1)} SM`;
    if (out) out.innerHTML = renderFosoOutputHTML();
  }

  function bindPlaygroundEvents() {
    if (state.pgTab === "bill_lint") {
      root.querySelectorAll("input[data-billfix]").forEach((cb) => {
        cb.addEventListener("change", () => {
          state.billFixes[cb.dataset.billfix] = cb.checked;
          updatePlaygroundBody();
        });
      });
      document.getElementById("pg-bill-none")?.addEventListener("click", () => {
        state.billFixes = { lb13: false, lb189_1: false, lb189_2: false, lbcsac157: false };
        updatePlaygroundBody();
      });
      document.getElementById("pg-bill-all")?.addEventListener("click", () => {
        state.billFixes = { lb13: true, lb189_1: true, lb189_2: true, lbcsac157: true };
        updatePlaygroundBody();
      });
    } else if (state.pgTab === "banking_solvency") {
      document.getElementById("sl-fp")?.addEventListener("input", (e) => { state.bankFp = Number(e.target.value); syncBankingLive(); });
      document.getElementById("sl-rwa")?.addEventListener("input", (e) => { state.bankRwa = Number(e.target.value); syncBankingLive(); });
      document.getElementById("sl-pas")?.addEventListener("input", (e) => { state.bankPasivos = Number(e.target.value); syncBankingLive(); });
      document.getElementById("preset-lbi")?.addEventListener("click", () => { state.bankFp = 50; state.bankRwa = 500; state.bankPasivos = 600; updatePlaygroundBody(); });
      document.getElementById("preset-crisis")?.addEventListener("click", () => { state.bankFp = 15; state.bankRwa = 500; state.bankPasivos = 600; updatePlaygroundBody(); });
    } else if (state.pgTab === "tax_cliff") {
      root.querySelectorAll("[data-taxc]").forEach((b) => {
        b.addEventListener("click", () => {
          state.taxCents = Number(b.dataset.taxc);
          const out = document.getElementById("pg-tax-out");
          if (out) out.innerHTML = renderTaxCliffOutputHTML();
        });
      });
      document.getElementById("cb-tax-repaired")?.addEventListener("change", (e) => {
        state.taxRepaired = e.target.checked;
        const out = document.getElementById("pg-tax-out");
        if (out) out.innerHTML = renderTaxCliffOutputHTML();
      });
    } else if (state.pgTab === "penal_art66") {
      const syncPenal = () => {
        const unit = I18N.getLang() === "es" ? "años" : "yr";
        const elMin = document.getElementById("val-pmin");
        const elMax = document.getElementById("val-pmax");
        const out = document.getElementById("pg-penal-out");
        if (elMin) elMin.textContent = `${state.penalMinYr} ${unit}`;
        if (elMax) elMax.textContent = `${state.penalMaxYr} ${unit}`;
        if (out) out.innerHTML = renderPenalArt66OutputHTML();
      };
      document.getElementById("sl-pmin")?.addEventListener("input", (e) => {
        state.penalPerpetual = false;
        state.penalMinYr = Number(e.target.value);
        if (state.penalMaxYr < state.penalMinYr) state.penalMaxYr = state.penalMinYr;
        syncPenal();
      });
      document.getElementById("sl-pmax")?.addEventListener("input", (e) => {
        state.penalPerpetual = false;
        state.penalMaxYr = Number(e.target.value);
        syncPenal();
      });
      root.querySelectorAll("[data-penal]").forEach((b) => {
        b.addEventListener("click", () => {
          const [lo, hi, perp] = b.dataset.penal.split(",").map(Number);
          state.penalPerpetual = perp === 1;
          if (!state.penalPerpetual) { state.penalMinYr = lo; state.penalMaxYr = hi; }
          updatePlaygroundBody();
        });
      });
    } else if (state.pgTab === "fosofamilia") {
      document.getElementById("sl-foso")?.addEventListener("input", (e) => { state.fosoSm = Number(e.target.value); syncFosoLive(); });
      root.querySelectorAll("[data-foso]").forEach((b) => {
        b.addEventListener("click", () => { state.fosoSm = Number(b.dataset.foso); updatePlaygroundBody(); });
      });
    } else if (state.pgTab === "datos_personales") {
      document.getElementById("dp-nat")?.addEventListener("click", () => { state.datosNatural = true; updatePlaygroundBody(); });
      document.getElementById("dp-leg")?.addEventListener("click", () => { state.datosNatural = false; updatePlaygroundBody(); });
      document.getElementById("dp-pub")?.addEventListener("click", () => { state.datosPrivate = false; updatePlaygroundBody(); });
      document.getElementById("dp-priv")?.addEventListener("click", () => { state.datosPrivate = true; updatePlaygroundBody(); });
    }
  }

  function updatePlaygroundBody() {
    const body = document.getElementById("playground-body");
    if (!body) return;
    body.innerHTML = renderPlaygroundHTML();
    bindPlaygroundEvents();
  }

  async function renderSemantics() {
    const theorems = await loadData("semantics.json");
    const filtered = state.semFilter === "all"
      ? theorems
      : theorems.filter((t) => t.suite === state.semFilter);

    const sevBadge = (s) => {
      if (s === "critical") return `<span class="badge badge-red">${esc(t("sevCritical"))}</span>`;
      if (s === "high") return `<span class="badge badge-amber">${esc(t("sevHigh"))}</span>`;
      if (s === "medium") return `<span class="badge badge-purple">${esc(t("sevMedium"))}</span>`;
      return `<span class="badge badge-blue">${esc(t("sevInvariant"))}</span>`;
    };

    root.innerHTML = `
      <div class="section-header">
        <div>
          <h1 class="section-title">${esc(t("semTitle"))}</h1>
          <p class="section-desc">${t("semDesc", { n: theorems.length })}</p>
        </div>
      </div>

      <section class="playground-shell">
        <div class="playground-tabs">
          <button class="pg-tab ${state.pgTab === "tax_cliff" ? "active" : ""}" data-pg="tax_cliff">${esc(t("pgTab1"))}</button>
          <button class="pg-tab ${state.pgTab === "penal_art66" ? "active" : ""}" data-pg="penal_art66">${esc(t("pgTab2"))}</button>
          <button class="pg-tab ${state.pgTab === "bill_lint" ? "active" : ""}" data-pg="bill_lint">${esc(t("pgTab3"))}</button>
          <button class="pg-tab ${state.pgTab === "banking_solvency" ? "active" : ""}" data-pg="banking_solvency">${esc(t("pgTab4"))}</button>
          <button class="pg-tab ${state.pgTab === "fosofamilia" ? "active" : ""}" data-pg="fosofamilia">${esc(t("pgTab5"))}</button>
          <button class="pg-tab ${state.pgTab === "datos_personales" ? "active" : ""}" data-pg="datos_personales">${esc(t("pgTab6"))}</button>
        </div>
        <div class="playground-body" id="playground-body">
          ${renderPlaygroundHTML()}
        </div>
      </section>

      <div class="scope-tabs">
        <button class="scope-btn ${state.semFilter === "all" ? "active" : ""}" data-sem="all">${esc(t("suiteAll"))} <span class="scope-count">${theorems.length}</span></button>
        <button class="scope-btn ${state.semFilter === "crypto" ? "active" : ""}" data-sem="crypto">${esc(t("suiteCrypto"))} <span class="scope-count">4</span></button>
        <button class="scope-btn ${state.semFilter === "tax" ? "active" : ""}" data-sem="tax">${esc(t("suiteTax"))} <span class="scope-count">4</span></button>
        <button class="scope-btn ${state.semFilter === "penal" ? "active" : ""}" data-sem="penal">${esc(t("suitePenal"))} <span class="scope-count">4</span></button>
        <button class="scope-btn ${state.semFilter === "labor" ? "active" : ""}" data-sem="labor">${esc(t("suiteLabor"))} <span class="scope-count">4</span></button>
        <button class="scope-btn ${state.semFilter === "national" ? "active" : ""}" data-sem="national">${esc(t("suiteNational"))} <span class="scope-count">7</span></button>
        <button class="scope-btn ${state.semFilter === "banking" ? "active" : ""}" data-sem="banking">${esc(t("suiteBanking"))} <span class="scope-count">6</span></button>
        <button class="scope-btn ${state.semFilter === "bill_lint" ? "active" : ""}" data-sem="bill_lint">${esc(t("suiteBill"))} <span class="scope-count">1</span></button>
      </div>

      <section class="theorem-list">
        ${filtered.map((rawThm) => {
          const thm = I18N.theoremText(rawThm);
          return `
            <article class="theorem-card">
              <div class="theorem-head">
                <div>
                  <div class="chip-row" style="margin-bottom:6px;">
                    ${sevBadge(thm.severity)}
                    <span class="badge badge-slate">${esc(thm.category)}</span>
                    ${thm.domains.map((d) => `<span class="badge badge-blue">${esc(d)}</span>`).join("")}
                  </div>
                  <h2 class="theorem-title">${esc(thm.title)}</h2>
                  <div class="theorem-name">theorem ${esc(thm.name)}</div>
                </div>
                <div class="chip-row">
                  ${thm.playground ? `<button class="btn btn-sm" data-jump-pg="${esc(thm.playground)}">${esc(t("tryPlayground"))}</button>` : ""}
                  <a class="btn-ghost btn-sm" href="${esc(thm.lean.github_url)}" target="_blank" rel="noopener">${esc(t("githubLeanSrc"))}</a>
                </div>
              </div>
              <p style="margin:8px 0 6px;">${esc(thm.summary)}</p>
              <p style="margin:0;font-size:13px;color:var(--text-secondary);"><strong>${esc(t("legalImpact"))}</strong> ${esc(thm.impact)}</p>
              <div class="theorem-witness"><strong>${esc(t("formalWitness"))}</strong> ${esc(thm.witness)}</div>
              <div class="chip-row" style="margin:10px 0 12px;">
                ${thm.statutes.map((s) => s.pdf_url
                  ? `<a class="badge badge-slate" href="${esc(s.pdf_url)}" target="_blank" rel="noopener">PDF: ${esc(s.label)} ↗</a>`
                  : `<span class="badge badge-slate">${esc(s.label)}</span>`).join("")}
              </div>
              <details>
                <summary style="cursor:pointer;font-weight:600;font-size:13px;color:var(--accent);margin-bottom:8px;">
                  ${esc(t("viewLeanDetails", { file: thm.lean.file, s: thm.lean.start_line, e: thm.lean.end_line }))}
                </summary>
                <pre class="lean-code">${highlightLean(thm.lean.snippet)}</pre>
              </details>
            </article>
          `;
        }).join("")}
      </section>
    `;

    root.querySelectorAll(".pg-tab").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.pgTab = btn.dataset.pg;
        renderSemantics();
      });
    });
    bindPlaygroundEvents();
    root.querySelectorAll("[data-sem]").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.semFilter = btn.dataset.sem;
        renderSemantics();
      });
    });
    root.querySelectorAll("[data-jump-pg]").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.pgTab = btn.dataset.jumpPg;
        renderSemantics();
        window.scrollTo({ top: 0, behavior: "smooth" });
      });
    });
  }

  /* -------------------- DEFINITION OVERLAPS VIEW -------------------- */
  async function renderOverlaps() {
    const overlaps = await loadData("overlaps.json");
    const allMaterias = Array.from(new Set(overlaps.flatMap((o) => o.materias))).sort();
    const q = state.overlapSearch.trim().toLowerCase();

    const list = overlaps
      .filter((o) => {
        if (state.overlapFeaturedOnly && !o.featured) return false;
        if (state.overlapMateria && !o.materias.includes(state.overlapMateria)) return false;
        if (q) {
          const hay = `${o.term} ${o.materias.join(" ")} ${o.definitions.map((d) => d.title + " " + d.definition).join(" ")}`.toLowerCase();
          if (!hay.includes(q)) return false;
        }
        return true;
      })
      .sort((a, b) => Number(b.featured) - Number(a.featured) || b.statute_count - a.statute_count);

    root.innerHTML = `
      <div class="section-header">
        <div>
          <h1 class="section-title">${esc(t("ovpTitle"))}</h1>
          <p class="section-desc">${esc(t("ovpDesc"))}</p>
        </div>
      </div>

      <div class="filter-bar">
        <input type="search" id="ov-search" class="input search-input" placeholder="${esc(t("ovpSearchPh"))}" value="${esc(state.overlapSearch)}" />
        <select id="ov-materia" class="select">
          <option value="">${esc(t("allDomains", { n: allMaterias.length }))}</option>
          ${allMaterias.map((m) => `<option value="${esc(m)}" ${state.overlapMateria === m ? "selected" : ""}>${esc(m)}</option>`).join("")}
        </select>
        <label style="display:inline-flex;align-items:center;gap:6px;font-size:13px;font-weight:600;cursor:pointer;">
          <input type="checkbox" id="ov-featured" ${state.overlapFeaturedOnly ? "checked" : ""} /> ${esc(t("ovpFeaturedOnly"))}
        </label>
        <span style="margin-left:auto;font-size:13px;color:var(--text-muted);">${t("ovpTermsShown", { n: list.length })}</span>
      </div>

      ${list.length === 0 ? `<div class="empty-state">${esc(t("ovpNoMatch"))}</div>` : list.map((o) => {
        const open = state.overlapExpanded.has(o.term);
        return `
          <article class="overlap-card">
            <div class="overlap-summary" data-term="${esc(o.term)}">
              <div>
                <span class="overlap-term">${esc(o.term)}</span>
                ${o.featured ? `<span class="badge badge-red" style="margin-left:8px;">${esc(t("ovpKeyBadge"))}</span>` : ""}
              </div>
              <div class="chip-row">
                ${o.materias.map((m) => `<span class="badge badge-blue">${esc(m)}</span>`).join("")}
                <span class="badge badge-slate">${esc(t("ovpStatutesUnit", { n: o.statute_count }))} · ${open ? "▾" : "▸"}</span>
              </div>
            </div>
            ${open ? `
              <div class="overlap-defs">
                ${o.definitions.slice(0, 24).map((d) => `
                  <div class="def-item">
                    <div class="def-item-head">
                      <span>${esc(d.title)} <span style="color:var(--text-muted);font-weight:500;">(Art. ${esc(d.art_num)})</span></span>
                      <span class="badge badge-blue">${esc(d.materia)}</span>
                    </div>
                    <p class="def-item-text">“${esc(d.definition)}”</p>
                    <div style="margin-top:8px;font-size:12px;">
                      <code>${esc(d.law)}</code>
                      ${d.pdf_url ? ` · <a href="${esc(d.pdf_url)}" target="_blank" rel="noopener">${esc(t("ovpOfficialPdf"))}</a>` : ""}
                    </div>
                  </div>
                `).join("")}
                ${o.definitions.length > 24 ? `<div style="grid-column:1/-1;font-size:12.5px;color:var(--text-muted);">${esc(t("ovpTruncated", { n: o.definitions.length }))}</div>` : ""}
              </div>
            ` : ""}
          </article>
        `;
      }).join("")}
    `;

    const sInput = document.getElementById("ov-search");
    let ovTimer;
    sInput.addEventListener("input", () => {
      clearTimeout(ovTimer);
      ovTimer = setTimeout(() => {
        state.overlapSearch = sInput.value;
        renderOverlaps();
        const el = document.getElementById("ov-search");
        if (el) { el.focus(); el.setSelectionRange(el.value.length, el.value.length); }
      }, 150);
    });
    document.getElementById("ov-materia").addEventListener("change", (e) => { state.overlapMateria = e.target.value; renderOverlaps(); });
    document.getElementById("ov-featured").addEventListener("change", (e) => { state.overlapFeaturedOnly = e.target.checked; renderOverlaps(); });
    root.querySelectorAll(".overlap-summary").forEach((el) => {
      el.addEventListener("click", () => {
        const term = el.dataset.term;
        if (state.overlapExpanded.has(term)) state.overlapExpanded.delete(term);
        else state.overlapExpanded.add(term);
        renderOverlaps();
      });
    });
  }

  /* -------------------- STATUTE CATALOG VIEW -------------------- */
  async function renderStatutes() {
    const statutes = await loadData("statutes.json");
    const materias = Array.from(new Set(statutes.map((s) => s.materia))).sort();
    const q = state.statuteSearch.trim().toLowerCase();

    const list = statutes.filter((s) => {
      if (state.statuteMateria && s.materia !== state.statuteMateria) return false;
      if (state.statuteFaultsOnly && s.genuine_faults === 0) return false;
      if (q) {
        const hay = `${s.code} ${s.title} ${s.materia} ${s.decreto} ${s.fecha_do}`.toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    }).sort((a, b) => b.genuine_faults - a.genuine_faults || b.proved_faults - a.proved_faults || a.title.localeCompare(b.title));

    const pageSize = 50;
    const totalPages = Math.max(1, Math.ceil(list.length / pageSize));
    if (state.statutePage > totalPages) state.statutePage = 1;
    const startIdx = (state.statutePage - 1) * pageSize;
    const pageRows = list.slice(startIdx, startIdx + pageSize);

    root.innerHTML = `
      <div class="section-header">
        <div>
          <h1 class="section-title">${esc(t("stTitle", { n: fmtNum(statutes.length) }))}</h1>
          <p class="section-desc">${t("stDesc")}</p>
        </div>
      </div>

      <div class="filter-bar">
        <input type="search" id="st-search" class="input search-input" placeholder="${esc(t("stSearchPh"))}" value="${esc(state.statuteSearch)}" />
        <select id="st-materia" class="select">
          <option value="">${esc(t("stAllDomains"))}</option>
          ${materias.map((m) => `<option value="${esc(m)}" ${state.statuteMateria === m ? "selected" : ""}>${esc(m)}</option>`).join("")}
        </select>
        <label style="display:inline-flex;align-items:center;gap:6px;font-size:13px;font-weight:600;cursor:pointer;">
          <input type="checkbox" id="st-faults" ${state.statuteFaultsOnly ? "checked" : ""} /> ${esc(t("stFaultsOnly"))}
        </label>
        <span style="margin-left:auto;font-size:13px;color:var(--text-muted);">${t("stCount", { n: fmtNum(list.length) })}</span>
      </div>

      <div class="table-wrap">
        <table class="data-table">
          <thead>
            <tr>
              <th>${esc(t("colStatute"))}</th>
              <th>${esc(t("colDomain"))}</th>
              <th>${esc(t("colDO"))}</th>
              <th>${esc(t("colStatus"))}</th>
              <th>${esc(t("colLinks"))}</th>
            </tr>
          </thead>
          <tbody>
            ${pageRows.map((s) => `
              <tr style="cursor:default;">
                <td>
                  <div class="statute-cell-title">${esc(s.title)}</div>
                  <div class="statute-cell-meta">${esc(s.code)}${s.decreto ? ` · D.L. ${esc(s.decreto)}` : ""}</div>
                </td>
                <td><span class="badge badge-blue">${esc(s.materia)}</span></td>
                <td style="white-space:nowrap;font-size:12.8px;color:var(--text-secondary);">${esc(s.fecha_do || "—")}</td>
                <td>
                  <div class="chip-row">
                    ${s.genuine_faults > 0
                      ? `<button class="badge badge-red" style="cursor:pointer;" data-jump-law="${esc(s.code)}" data-jump-scope="genuine">${esc(t("stConfirmedChip", { n: s.genuine_faults }))}</button>`
                      : s.proved_faults > 0
                        ? `<button class="badge badge-amber" style="cursor:pointer;" data-jump-law="${esc(s.code)}" data-jump-scope="proved">${esc(t("stProvedChip", { n: s.proved_faults }))}</button>`
                        : `<span class="badge badge-green">${esc(t("stZeroChip"))}</span>`}
                    ${s.outdated_faults > 0
                      ? `<button class="badge badge-slate" style="cursor:pointer;" data-jump-law="${esc(s.code)}" data-jump-scope="outdated">${esc(t("stOutdatedChip", { n: s.outdated_faults }))}</button>`
                      : ""}
                  </div>
                </td>
                <td style="white-space:nowrap;">
                  <div class="chip-row">
                    ${s.pdf_url ? `<a class="btn-ghost btn-sm" href="${esc(s.pdf_url)}" target="_blank" rel="noopener">PDF ↗</a>` : ""}
                    ${s.lean_url ? `<a class="btn-ghost btn-sm" href="${esc(s.lean_url)}" target="_blank" rel="noopener">Lean ↗</a>` : ""}
                  </div>
                </td>
              </tr>
            `).join("")}
          </tbody>
        </table>
        <div class="pagination">
          <div>${t("showingStatutes", { a: startIdx + 1, b: Math.min(startIdx + pageSize, list.length), total: fmtNum(list.length) })}</div>
          <div class="chip-row">
            <button class="btn-ghost btn-sm" id="st-prev" ${state.statutePage <= 1 ? "disabled" : ""}>${esc(t("pagePrev"))}</button>
            <span>${esc(t("pageLabel", { page: state.statutePage, total: totalPages }))}</span>
            <button class="btn-ghost btn-sm" id="st-next" ${state.statutePage >= totalPages ? "disabled" : ""}>${esc(t("pageNext"))}</button>
          </div>
        </div>
      </div>
    `;

    const sInput = document.getElementById("st-search");
    let stTimer;
    sInput.addEventListener("input", () => {
      clearTimeout(stTimer);
      stTimer = setTimeout(() => {
        state.statuteSearch = sInput.value; state.statutePage = 1; renderStatutes();
        const el = document.getElementById("st-search");
        if (el) { el.focus(); el.setSelectionRange(el.value.length, el.value.length); }
      }, 150);
    });
    document.getElementById("st-materia").addEventListener("change", (e) => { state.statuteMateria = e.target.value; state.statutePage = 1; renderStatutes(); });
    document.getElementById("st-faults").addEventListener("change", (e) => { state.statuteFaultsOnly = e.target.checked; state.statutePage = 1; renderStatutes(); });
    document.getElementById("st-prev")?.addEventListener("click", () => { state.statutePage--; renderStatutes(); window.scrollTo(0, 0); });
    document.getElementById("st-next")?.addEventListener("click", () => { state.statutePage++; renderStatutes(); window.scrollTo(0, 0); });
    root.querySelectorAll("[data-jump-law]").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.faultMateria = ""; state.faultKind = ""; state.faultVerdict = "";
        navigate("faults", { scope: btn.dataset.jumpScope, q: btn.dataset.jumpLaw });
      });
    });
  }

  /* -------------------- Router & Global Shortcuts -------------------- */
  async function renderRoute(reopenDrawerIdx = -1) {
    const { openId } = parseHash();
    updateNavHighlight();
    closeFaultDrawer();
    root.innerHTML = `<div class="loading-state">${esc(t("loadingShort"))}</div>`;
    try {
      if (state.tab === "overview") await renderOverview();
      else if (state.tab === "faults") {
        await renderFaults(openId);
        if (reopenDrawerIdx >= 0 && reopenDrawerIdx < state.filteredFaults.length) {
          openFaultDrawer(reopenDrawerIdx);
        }
      }
      else if (state.tab === "semantics") await renderSemantics();
      else if (state.tab === "overlaps") await renderOverlaps();
      else if (state.tab === "statutes") await renderStatutes();
    } catch (err) {
      root.innerHTML = `<div class="empty-state"><strong>${esc(t("errorLoad"))}</strong> ${esc(err.message)}<br/><small>${t("errorLocalHint")}</small></div>`;
    }
  }

  function init() {
    initTheme();
    initLang();
    document.querySelectorAll(".nav-btn").forEach((btn) => {
      btn.addEventListener("click", () => navigate(btn.dataset.tab));
    });

    drawerBackdrop.addEventListener("click", closeFaultDrawer);
    document.getElementById("drawer-close").addEventListener("click", closeFaultDrawer);
    document.getElementById("drawer-prev").addEventListener("click", () => openFaultDrawer(state.activeFaultIdx - 1));
    document.getElementById("drawer-next").addEventListener("click", () => openFaultDrawer(state.activeFaultIdx + 1));

    window.addEventListener("keydown", (e) => {
      if (e.key === "Escape" && drawer.classList.contains("open")) {
        closeFaultDrawer();
      } else if (drawer.classList.contains("open") && e.key === "ArrowUp") {
        e.preventDefault();
        openFaultDrawer(state.activeFaultIdx - 1);
      } else if (drawer.classList.contains("open") && e.key === "ArrowDown") {
        e.preventDefault();
        openFaultDrawer(state.activeFaultIdx + 1);
      } else if (e.key === "/" && !/INPUT|TEXTAREA|SELECT/.test(document.activeElement.tagName)) {
        const inp = document.querySelector(".search-input");
        if (inp) { e.preventDefault(); inp.focus(); }
      }
    });

    window.addEventListener("hashchange", () => renderRoute());
    renderRoute();
  }

  init();
})();
