// AppShell v6.0 — 4 vùng cố định, TreeView 3 cấp thu gọn mặc định, Xem danh mục gốc, Bảo mật ĐGN
window.QemsAppShell = {
  expandedStds: new Set(),
  expandedCrits: new Set(),
  origModalTab: "MOET_2025",

  async mount(pageId, renderPageFn) {
    await window.QemsStore.ensureCatalogLoaded();
    window.STATE = window.QemsStore.get();
    window.CURRENT_PAGE_ID = pageId;
    window.RENDER_CURRENT_PAGE = renderPageFn;

    // Mặc định khi tải trang: thu gọn toàn bộ các cấp con (chỉ hiện 8 Tiêu chuẩn)
    this.expandedStds = new Set();
    this.expandedCrits = new Set();

    if (window.STATE.role === "ASSESSOR" && pageId !== "portal") {
      window.location.href = "portal.html";
      return;
    }

    this.applyAssessorSecurity();
    this.bindShellControls();
    this.ensureWatermarkAndModal();
    this.refreshAll();
  },

  applyAssessorSecurity() {
    const isAssessor = window.STATE.role === "ASSESSOR";
    document.body.classList.toggle("assessor-mode", isAssessor);
    if (isAssessor && !window._qemsSecBound) {
      window._qemsSecBound = true;
      document.addEventListener("contextmenu", e => {
        if (window.STATE && window.STATE.role === "ASSESSOR") e.preventDefault();
      });
      document.addEventListener("copy", e => {
        if (window.STATE && window.STATE.role === "ASSESSOR") e.preventDefault();
      });
      document.addEventListener("keydown", e => {
        if (window.STATE && window.STATE.role === "ASSESSOR") {
          const k = (e.key || "").toLowerCase();
          if ((e.ctrlKey || e.metaKey) && (k === "p" || k === "s" || k === "c")) {
            e.preventDefault();
            window.QemsStore.toast("Chế độ chỉ đọc — Đã khóa In / Tải / Sao chép");
          }
        }
      });
    }
  },

  ensureWatermarkAndModal() {
    if (!document.getElementById("watermarkOverlay")) {
      const wm = document.createElement("div");
      wm.id = "watermarkOverlay";
      wm.className = "watermark-overlay";
      let cells = "";
      for (let i = 0; i < 20; i++) cells += "<div>QEMS · CHỈ ĐỌC · ĐOÀN ĐÁNH GIÁ NGOÀI</div>";
      wm.innerHTML = '<div class="watermark-grid">' + cells + "</div>";
      document.body.appendChild(wm);
    }
    if (!document.getElementById("origCatalogModal")) {
      const m = document.createElement("div");
      m.id = "origCatalogModal";
      m.className = "modal-backdrop";
      m.innerHTML = `
        <div class="modal-box">
          <div class="modal-head">
            <h3>Danh mục minh chứng gốc (Chế độ đọc)</h3>
            <div class="toolbar">
              <input class="input" id="origModalSearch" placeholder="Tìm mã hoặc tên minh chứng..." style="height:28px;width:230px;font-size:12px;" />
              <button class="btn btn-outline btn-sm" id="btnCloseOrigModal">Đóng</button>
            </div>
          </div>
          <div style="padding:0 18px;border-bottom:1px solid var(--border);display:flex;align-items:center;justify-content:space-between;background:#FAFCFF;">
            <div class="tabs" style="margin-bottom:0;border-bottom:none;">
              <button class="tab-btn active" data-orig-tab="MOET_2025">Bộ GD&amp;ĐT TT 04/2025 (162 mục)</button>
              <button class="tab-btn" data-orig-tab="AUN_QA_4_0">AUN-QA v4.0 (159 mục)</button>
            </div>
            <span id="origModalCount" style="font-size:12px;color:var(--muted);font-weight:600;"></span>
          </div>
          <div class="modal-body" id="origModalBody"></div>
        </div>`;
      document.body.appendChild(m);
      document.getElementById("btnCloseOrigModal").onclick = () => m.classList.remove("open");
      m.onclick = (e) => { if (e.target === m) m.classList.remove("open"); };
      document.getElementById("origModalSearch").oninput = () => this.renderOriginalCatalogModal();
      m.querySelectorAll("[data-orig-tab]").forEach(btn => {
        btn.onclick = () => {
          this.origModalTab = btn.dataset.origTab;
          m.querySelectorAll("[data-orig-tab]").forEach(b => b.classList.toggle("active", b === btn));
          this.renderOriginalCatalogModal();
        };
      });
    }
  },

  openOriginalCatalogModal(defaultSet) {
    if (defaultSet === "AUN_QA_4_0" || defaultSet === "MOET_2025") this.origModalTab = defaultSet;
    const m = document.getElementById("origCatalogModal");
    if (!m) return;
    m.querySelectorAll("[data-orig-tab]").forEach(b => b.classList.toggle("active", b.dataset.origTab === this.origModalTab));
    const srch = document.getElementById("origModalSearch");
    if (srch) srch.value = "";
    this.renderOriginalCatalogModal();
    m.classList.add("open");
  },

  renderOriginalCatalogModal() {
    const body = document.getElementById("origModalBody");
    const cnt = document.getElementById("origModalCount");
    const q = (document.getElementById("origModalSearch")?.value || "").trim().toLowerCase();
    const ds = window.QemsStore.getRawDataset(this.origModalTab);
    const esc = window.QemsStore.esc;
    let rows = [];
    (ds.standards || []).forEach(s => {
      (s.criteria || []).forEach(c => {
        (c.evidences || []).forEach(e => {
          const hay = (e.code + " " + e.name + " " + e.unit + " " + s.code + " " + c.code).toLowerCase();
          if (!q || hay.includes(q)) rows.push({ s, c, e });
        });
      });
    });
    if (cnt) cnt.textContent = rows.length + " minh chứng";
    const isAssessor = window.STATE.role === "ASSESSOR";
    let html = isAssessor
      ? '<div class="readonly-banner"><span>Chế độ chỉ đọc — Đã khóa tải xuống, in và sao chép</span><span>Watermark đang bật</span></div>'
      : "";
    html += `<div class="tbl-wrap"><table class="tbl"><thead><tr>
      <th style="width:72px;">Tiêu chí</th>
      <th style="width:130px;">Mã minh chứng</th>
      <th>Tên minh chứng</th>
      <th style="width:150px;">Đơn vị phụ trách</th>
      <th style="width:82px;">Hộp vật lý</th>
      <th style="width:74px;">Định dạng</th>
    </tr></thead><tbody>`;
    rows.forEach(r => {
      html += `<tr>
        <td class="mono">${esc(r.c.code)}</td>
        <td class="mono" style="font-weight:600;color:var(--primary);">${esc(r.e.code)}</td>
        <td>${esc(r.e.name)}</td>
        <td>${esc(r.e.unit)}</td>
        <td class="mono">${esc(r.e.box)}</td>
        <td>${window.QemsStore.formatTag(r.e.format)}</td>
      </tr>`;
    });
    html += "</tbody></table></div>";
    if (body) body.innerHTML = html;
  },

  bindShellControls() {
    const btnL = document.getElementById("btnToggleLeft");
    const btnR = document.getElementById("btnToggleRight");
    const btnOut = document.getElementById("btnLogout");
    const tSrch = document.getElementById("treeSearch");
    const btnExp = document.getElementById("btnTreeExpandAll");
    const btnCol = document.getElementById("btnTreeCollapseAll");
    const roleSel = document.getElementById("selRoleQuick");

    if (btnL) btnL.onclick = () => document.getElementById("leftSidebar")?.classList.toggle("collapsed");
    if (btnR) btnR.onclick = () => document.getElementById("rightSidebar")?.classList.toggle("collapsed");
    if (btnOut) btnOut.onclick = () => { window.location.href = "../index.html"; };
    if (tSrch) tSrch.oninput = () => this.renderTree();

    if (btnExp) {
      btnExp.onclick = () => {
        const { standards } = window.QemsStore.getFilteredTree(window.STATE);
        this.expandedStds = new Set(standards.map(s => s.id));
        this.expandedCrits = new Set();
        standards.forEach(s => s.criteria.forEach(c => this.expandedCrits.add(c.id)));
        this.renderTree();
      };
    }
    if (btnCol) {
      btnCol.onclick = () => {
        this.expandedStds = new Set();
        this.expandedCrits = new Set();
        this.renderTree();
      };
    }

    if (roleSel) {
      roleSel.value = window.STATE.role;
      roleSel.onchange = (e) => {
        window.STATE.role = e.target.value;
        window.STATE.selectedEvId = null;
        window.QemsStore.save(window.STATE);
        if (window.STATE.role === "ASSESSOR") {
          window.location.href = "portal.html";
        } else if (window.CURRENT_PAGE_ID === "portal") {
          window.location.href = "dashboard.html";
        } else {
          const allowed = window.QEMS_ROLES[window.STATE.role].menus;
          if (!allowed.includes(window.CURRENT_PAGE_ID)) {
            window.location.href = allowed[0] + ".html";
          } else {
            this.expandedStds = new Set();
            this.expandedCrits = new Set();
            this.refreshAll();
          }
        }
      };
    }

    const bindSel = (id, key) => {
      const el = document.getElementById(id);
      if (!el) return;
      el.value = window.STATE.filters[key];
      el.onchange = (e) => {
        window.STATE.filters[key] = e.target.value;
        if (key === "standardSet" || key === "program") {
          window.STATE.selectedEvId = null;
          this.expandedStds = new Set();
          this.expandedCrits = new Set();
        }
        window.QemsStore.save(window.STATE);
        this.refreshAll();
      };
    };
    bindSel("selLevel", "level");
    bindSel("selMajor", "major");
    bindSel("selProgram", "program");
    bindSel("selStandardSet", "standardSet");
  },

  renderRightNav() {
    const list = document.getElementById("rightNavList");
    if (!list) return;
    if (window.STATE.role === "ASSESSOR") {
      list.innerHTML = "";
      return;
    }
    const allowed = window.QEMS_ROLES[window.STATE.role]?.menus || [];
    list.innerHTML = window.QEMS_NAV.filter(m => allowed.includes(m.id)).map(m => `
      <a class="nav-item ${m.id === window.CURRENT_PAGE_ID && !window.STATE.selectedEvId ? "active" : ""}" href="${m.href}">
        <span class="nav-ic">${m.icon}</span>
        <span class="lbl">${m.label}</span>
      </a>
    `).join("");
  },

  renderTree() {
    const body = document.getElementById("treeBody");
    if (!body) return;
    const esc = window.QemsStore.esc;
    const q = (document.getElementById("treeSearch")?.value || "").trim().toLowerCase();
    const { standards } = window.QemsStore.getFilteredTree(window.STATE);

    if (!standards.length) {
      body.innerHTML = '<div class="tree-empty">Không có minh chứng phù hợp</div>';
      return;
    }

    let html = "";
    standards.forEach(std => {
      let stdEvCount = 0;
      const matchedCriteria = [];

      std.criteria.forEach(crit => {
        const matchedEvs = crit.evidences.filter(ev => {
          if (!q) return true;
          return (ev.code + " " + ev.name + " " + crit.code + " " + std.code).toLowerCase().includes(q);
        });
        if (matchedEvs.length > 0) {
          stdEvCount += matchedEvs.length;
          matchedCriteria.push(Object.assign({}, crit, { evidences: matchedEvs }));
        }
      });

      if (matchedCriteria.length === 0) return;

      const isStdOpen = q ? true : this.expandedStds.has(std.id);
      html += `<div class="tree-std">
        <div class="tree-std-row" data-toggle-std="${esc(std.id)}" title="${esc(std.code + ": " + std.name)}">
          <span class="tree-arrow">${isStdOpen ? "▾" : "▸"}</span>
          <span class="tree-std-label">${esc(std.code)}: ${esc(std.name)}</span>
          <span class="tree-count">${stdEvCount}</span>
        </div>`;

      if (isStdOpen) {
        html += '<div class="tree-crit-list">';
        matchedCriteria.forEach(crit => {
          const isCritOpen = q ? true : this.expandedCrits.has(crit.id);
          const critShort = crit.name && crit.name !== ("Tiêu chí " + crit.code)
            ? crit.code + ": " + crit.name
            : "Tiêu chí " + crit.code;
          html += `<div class="tree-crit">
            <div class="tree-crit-row" data-toggle-crit="${esc(crit.id)}" title="${esc(critShort)}">
              <span class="tree-arrow">${isCritOpen ? "▾" : "▸"}</span>
              <span class="tree-crit-label">${esc(critShort)}</span>
              <span class="tree-count">${crit.evidences.length}</span>
            </div>`;
          if (isCritOpen) {
            html += '<div class="tree-ev-list">';
            crit.evidences.forEach(ev => {
              const active = window.STATE.selectedEvId === ev.id ? "active" : "";
              html += `<div class="tree-ev-item ${active}" data-open-ev="${esc(ev.id)}" title="${esc(ev.code + " — " + ev.name)}">
                <span class="dot ${window.QemsStore.statusDot(ev.status)}"></span>
                <span>${esc(ev.code)}</span>
              </div>`;
            });
            html += "</div>";
          }
          html += "</div>";
        });
        html += "</div>";
      }
      html += "</div>";
    });

    body.innerHTML = html || '<div class="tree-empty">Không tìm thấy kết quả</div>';

    body.querySelectorAll("[data-toggle-std]").forEach(el => {
      el.onclick = () => {
        const id = el.dataset.toggleStd;
        if (this.expandedStds.has(id)) this.expandedStds.delete(id);
        else this.expandedStds.add(id);
        this.renderTree();
      };
    });
    body.querySelectorAll("[data-toggle-crit]").forEach(el => {
      el.onclick = () => {
        const id = el.dataset.toggleCrit;
        if (this.expandedCrits.has(id)) this.expandedCrits.delete(id);
        else this.expandedCrits.add(id);
        this.renderTree();
      };
    });
    body.querySelectorAll("[data-open-ev]").forEach(el => {
      el.onclick = () => {
        window.STATE.selectedEvId = el.dataset.openEv;
        window.STATE.detailTab = "files";
        window.QemsStore.save(window.STATE);
        this.refreshAll();
      };
    });
  },

  renderEvidenceDetail(ev) {
    const main = document.getElementById("mainContent");
    if (!main) return;
    const esc = window.QemsStore.esc;
    const isAssessor = window.STATE.role === "ASSESSOR";
    const canApprove = window.STATE.role === "ADMIN" || window.STATE.role === "DEAN";
    const tab = window.STATE.detailTab || "files";

    let tabBody = "";
    if (tab === "files") {
      tabBody = `
        <div class="pdf-viewer-box">
          <div class="pdf-sheet">
            <div style="display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid var(--border);padding-bottom:10px;margin-bottom:14px;">
              <div>
                <div class="mono" style="font-weight:700;color:var(--primary);">${esc(ev.code)} · ${esc(ev.version)}</div>
                <div style="font-size:12px;color:var(--muted);">Khóa / Năm áp dụng: ${esc(ev.cohort)} · Hộp vật lý: ${esc(ev.box)}</div>
              </div>
              <div class="toolbar">
                ${window.QemsStore.formatTag(ev.format)}
                ${!isAssessor ? `<button class="btn btn-outline btn-sm" id="btnUploadNewVer">Tải phiên bản mới</button>` : `<span class="badge b-warn">Chỉ đọc</span>`}
              </div>
            </div>
            <h4 style="font-size:15px;margin-bottom:10px;">${esc(ev.name)}</h4>
            <p style="font-size:13px;color:var(--text-2);margin-bottom:10px;">Đơn vị ban hành / phụ trách: <strong>${esc(ev.unit)}</strong></p>
            <p style="font-size:13px;color:var(--text-2);margin-bottom:10px;">Thuộc: <strong>${esc(ev.stdCode)}</strong> · Tiêu chí <strong>${esc(ev.critCode)}</strong></p>
            <div style="padding:12px;background:#F8FAFC;border:1px dashed var(--border-strong);border-radius:6px;font-size:12.5px;color:var(--muted);">
              Bản xem trước tệp <strong>${esc(ev.code)}.${ev.format === "DOCX" ? "docx" : "pdf"}</strong> (${esc(ev.version)}). Định dạng hợp lệ: chỉ Word (.docx) hoặc PDF (.pdf).
            </div>
          </div>
        </div>`;
    } else if (tab === "approval") {
      tabBody = `
        <div class="card">
          <div class="card-head"><span>Trạng thái phê duyệt</span>${window.QemsStore.statusBadge(ev.status)}</div>
          <div class="card-body">
            <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin-bottom:14px;">
              <div><div class="kpi-label">Phụ trách</div><div style="font-weight:600;margin-top:3px;">${esc(ev.assignee)}</div></div>
              <div><div class="kpi-label">Phiên bản</div><div class="mono" style="font-weight:600;margin-top:3px;">${esc(ev.version)}</div></div>
              <div><div class="kpi-label">Hộp vật lý</div><div class="mono" style="font-weight:600;margin-top:3px;">${esc(ev.box)}</div></div>
            </div>
            ${canApprove ? `
              <div class="toolbar">
                <button class="btn btn-primary btn-sm" id="btnApproveEv">Phê duyệt</button>
                <button class="btn btn-outline btn-sm" id="btnReturnEv">Trả về chỉnh sửa</button>
              </div>` : `<div style="font-size:12.5px;color:var(--muted);">Chỉ Admin hoặc Trưởng khoa có quyền phê duyệt.</div>`}
          </div>
        </div>`;
    } else {
      const logs = (window.STATE.logs || []).filter(l => l.target === ev.code || true).slice(0, 6);
      tabBody = `
        <div class="card">
          <div class="card-head"><span>Lịch sử thay đổi (Log)</span></div>
          <div class="tbl-wrap"><table class="tbl"><thead><tr><th>Thời gian</th><th>Người thực hiện</th><th>Hành động</th></tr></thead><tbody>
            ${logs.map(l => `<tr><td class="mono">${esc(l.time)}</td><td>${esc(l.user)}</td><td>${esc(l.action)}</td></tr>`).join("")}
          </tbody></table></div>
        </div>`;
    }

    main.innerHTML = `
      ${isAssessor ? '<div class="readonly-banner"><span>Đoàn đánh giá ngoài — Chế độ chỉ đọc tuyệt đối</span><span>Watermark đang bật · Khóa Tải/In/Copy</span></div>' : ""}
      <div class="page-head">
        <div class="page-title">
          <button class="btn btn-outline btn-sm" id="btnBackFromDetail">← Quay lại</button>
          <span class="mono" style="color:var(--primary);">${esc(ev.code)}</span>
          ${window.QemsStore.statusBadge(ev.status)}
        </div>
        <div class="toolbar">
          <span class="badge b-gray">${esc(ev.stdCode)} · TC ${esc(ev.critCode)}</span>
        </div>
      </div>
      <div class="tabs">
        <button class="tab-btn ${tab === "files" ? "active" : ""}" data-dtab="files">Tệp (.docx / .pdf)</button>
        ${!isAssessor ? `<button class="tab-btn ${tab === "approval" ? "active" : ""}" data-dtab="approval">Phê duyệt</button>` : ""}
        ${!isAssessor ? `<button class="tab-btn ${tab === "logs" ? "active" : ""}" data-dtab="logs">Lịch sử (Log)</button>` : ""}
      </div>
      ${tabBody}
    `;

    document.getElementById("btnBackFromDetail").onclick = () => {
      window.STATE.selectedEvId = null;
      window.QemsStore.save(window.STATE);
      this.refreshAll();
    };
    main.querySelectorAll("[data-dtab]").forEach(b => {
      b.onclick = () => {
        window.STATE.detailTab = b.dataset.dtab;
        window.QemsStore.save(window.STATE);
        this.renderEvidenceDetail(ev);
      };
    });
    const btnUp = document.getElementById("btnUploadNewVer");
    if (btnUp) btnUp.onclick = () => {
      window.STATE.statusOverrides[ev.id] = "Chờ duyệt";
      window.STATE.logs.unshift({ time: "27/11/2026 10:20", user: window.QEMS_ROLES[window.STATE.role].userName, action: "Tải phiên bản mới " + ev.code, target: ev.code });
      window.QemsStore.save(window.STATE);
      window.QemsStore.toast("Đã tải lên phiên bản mới (.pdf) — Chuyển sang Chờ duyệt");
      this.refreshAll();
    };
    const btnApp = document.getElementById("btnApproveEv");
    if (btnApp) btnApp.onclick = () => {
      window.STATE.statusOverrides[ev.id] = "Đã duyệt";
      window.STATE.logs.unshift({ time: "27/11/2026 10:22", user: window.QEMS_ROLES[window.STATE.role].userName, action: "Phê duyệt " + ev.code, target: ev.code });
      window.QemsStore.save(window.STATE);
      window.QemsStore.toast("Đã phê duyệt " + ev.code);
      this.refreshAll();
    };
    const btnRet = document.getElementById("btnReturnEv");
    if (btnRet) btnRet.onclick = () => {
      window.STATE.statusOverrides[ev.id] = "Đang soạn";
      window.STATE.logs.unshift({ time: "27/11/2026 10:23", user: window.QEMS_ROLES[window.STATE.role].userName, action: "Trả về chỉnh sửa " + ev.code, target: ev.code });
      window.QemsStore.save(window.STATE);
      window.QemsStore.toast("Đã trả về chỉnh sửa " + ev.code);
      this.refreshAll();
    };
  },

  refreshAll() {
    this.applyAssessorSecurity();
    this.renderRightNav();
    this.renderTree();
    if (window.STATE.selectedEvId) {
      const ev = window.QemsStore.findEvidenceById(window.STATE, window.STATE.selectedEvId);
      if (ev) {
        this.renderEvidenceDetail(ev);
        return;
      } else {
        window.STATE.selectedEvId = null;
      }
    }
    if (typeof window.RENDER_CURRENT_PAGE === "function") {
      window.RENDER_CURRENT_PAGE();
    }
  }
};
