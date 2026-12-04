
// ====== MODULE KHO VẬT LÝ & SƠ ĐỒ 3D TƯƠNG TÁC (KHÔNG DÙNG MÃ QR) ======
window.QemsWarehouse3D = {
  tab: "3d",
  selectedBoxId: "CNTT-GD-H01",
  searchText: "",
  foundResult: null,
  cam: { rx: -8, ry: -14, scale: 0.96 },
  borrows: [
    { id: "PM-01", borrower: "Nguyễn Văn Thẩm Định", boxId: "CNTT-GD-H01", evCode: "H1.01.01.01", from: "03/11/2026", due: "10/12/2026", status: "Đang mượn" },
    { id: "PM-02", borrower: "ThS. Nam", boxId: "CNTT-GD-H03", evCode: "H3.03.01.01", from: "18/11/2026", due: "02/12/2026", status: "Đang mượn" }
  ],
  boxesMeta: [
    // Tủ 1: Bộ GD&ĐT (KD-P101-T1)
    { id: "CNTT-GD-H01", short: "H01", stdTag: "GD", setId: "MOET_2025", stdIdx: 0, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 1", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: true },
    { id: "CNTT-GD-H03", short: "H03", stdTag: "GD", setId: "MOET_2025", stdIdx: 2, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 1", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: true },
    { id: "CNTT-GD-H02", short: "H02", stdTag: "GD", setId: "MOET_2025", stdIdx: 1, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 1", comp: "Ngăn 2", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-GD-H04", short: "H04", stdTag: "GD", setId: "MOET_2025", stdIdx: 3, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 1", comp: "Ngăn 2", status: "SEALED", cap: 30, borrowed: false },
    { id: "CNTT-GD-H05", short: "H05", stdTag: "GD", setId: "MOET_2025", stdIdx: 4, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 2", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-GD-H07", short: "H07", stdTag: "GD", setId: "MOET_2025", stdIdx: 6, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 2", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-GD-H06", short: "H06", stdTag: "GD", setId: "MOET_2025", stdIdx: 5, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 2", comp: "Ngăn 2", status: "SEALED", cap: 30, borrowed: false },
    { id: "CNTT-GD-H08", short: "H08", stdTag: "GD", setId: "MOET_2025", stdIdx: 7, cab: "Tủ 1", cabCode: "KD-P101-T1", shelf: "Kệ 2", comp: "Ngăn 2", status: "OPEN", cap: 30, borrowed: false },
    // Tủ 2: AUN-QA v4.0 (KD-P101-T2)
    { id: "CNTT-AUN-H01", short: "H01", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 0, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 1", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-AUN-H03", short: "H03", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 2, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 1", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-AUN-H02", short: "H02", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 1, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 1", comp: "Ngăn 2", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-AUN-H04", short: "H04", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 3, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 1", comp: "Ngăn 2", status: "SEALED", cap: 30, borrowed: false },
    { id: "CNTT-AUN-H05", short: "H05", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 4, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 2", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-AUN-H07", short: "H07", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 6, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 2", comp: "Ngăn 1", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-AUN-H06", short: "H06", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 5, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 2", comp: "Ngăn 2", status: "OPEN", cap: 30, borrowed: false },
    { id: "CNTT-AUN-H08", short: "H08", stdTag: "AUN", setId: "AUN_QA_4_0", stdIdx: 7, cab: "Tủ 2", cabCode: "KD-P101-T2", shelf: "Kệ 2", comp: "Ngăn 2", status: "OPEN", cap: 30, borrowed: false }
  ],

  getBoxEvidences(box) {
    const ds = window.QemsStore.getRawDataset(box.setId);
    const std = (ds.standards || [])[box.stdIdx];
    if (!std) return [];
    const list = [];
    (std.criteria || []).forEach(c => (c.evidences || []).forEach(e => list.push(Object.assign({}, e, { critCode: c.code }))));
    return list;
  },

  findByQuery(q) {
    const k = (q || "").trim().toLowerCase();
    if (!k) return null;
    // Match box directly
    for (const b of this.boxesMeta) {
      if (b.id.toLowerCase().includes(k) || b.short.toLowerCase() === k) {
        return { box: b, ev: this.getBoxEvidences(b)[0] || null };
      }
    }
    // Match evidence code or name across both sets
    for (const b of this.boxesMeta) {
      const evs = this.getBoxEvidences(b);
      const hit = evs.find(e => (e.code + " " + e.name).toLowerCase().includes(k));
      if (hit) {
        const pairBox = this.boxesMeta.find(x => x.stdIdx === b.stdIdx && x.setId !== b.setId);
        return { box: b, pairBox, ev: hit };
      }
    }
    return null;
  },

  render(container, onOpenEvidence) {
    const esc = window.QemsStore.esc;
    const activeBox = this.boxesMeta.find(b => b.id === this.selectedBoxId) || this.boxesMeta[0];
    const boxEvs = this.getBoxEvidences(activeBox);
    const activeBorrow = this.borrows.find(p => p.boxId === activeBox.id && p.status === "Đang mượn");

    let tabHtml = "";
    if (this.tab === "3d") {
      const renderCabinet = (cabName, cabCode, isAun) => {
        const cls = isAun ? "aun" : "gd";
        const shelfHtml = (shelfName) => {
          const compHtml = (compName) => {
            const bList = this.boxesMeta.filter(b => b.cab === cabName && b.shelf === shelfName && b.comp === compName);
            return `<div class="wh-comp">
              <div class="wh-comp-boxes">
                ${bList.map(b => `
                  <div class="wh-box-3d ${cls} ${b.id === activeBox.id ? "selected" : ""}" data-wh-box="${esc(b.id)}" title="${esc(b.id + " (" + b.cab + " > " + b.shelf + " > " + b.comp + ")")}">
                    ${b.borrowed ? '<span class="borrow-dot" title="Có hồ sơ đang mượn"></span>' : ""}
                    <span>${esc(b.short)}</span>
                    <span class="sub-tag">${esc(b.stdTag)}</span>
                  </div>`).join("")}
              </div>
              <div class="wh-comp-lbl">${esc(compName)}</div>
            </div>`;
          };
          return `<div class="wh-shelf-row">
            <span class="wh-shelf-lbl">${esc(shelfName)}</span>
            ${compHtml("Ngăn 1")}
            ${compHtml("Ngăn 2")}
          </div>`;
        };
        return `<div class="wh-cab-wrap">
          <div class="wh-cab-tag ${cls}">${esc(cabName)} · ${esc(cabCode)}</div>
          <div class="wh-cabinet">
            ${shelfHtml("Kệ 1")}
            ${shelfHtml("Kệ 2")}
          </div>
        </div>`;
      };

      const bannerHtml = this.foundResult ? `
        <div class="wh-loc-banner">
          <div><strong>${esc(this.foundResult.ev ? this.foundResult.ev.code + " — " + this.foundResult.ev.name : this.foundResult.box.id)}</strong></div>
          <div style="margin-top:4px;">● <strong>Bản giấy gốc:</strong> hộp <span class="mono">${esc(this.foundResult.box.id)}</span> – ${esc(this.foundResult.box.cab)} &gt; ${esc(this.foundResult.box.shelf)} &gt; ${esc(this.foundResult.box.comp)}</div>
          ${this.foundResult.pairBox ? `<div>○ <strong>Phiếu chỉ dẫn (dùng chung):</strong> hộp <span class="mono">${esc(this.foundResult.pairBox.id)}</span> – ${esc(this.foundResult.pairBox.cab)} &gt; ${esc(this.foundResult.pairBox.shelf)} &gt; ${esc(this.foundResult.pairBox.comp)}</div>` : ""}
          ${this.foundResult.box.borrowed ? `<div class="wh-borrow-warn">Bản giấy đang được <strong>Nguyễn Văn Thẩm Định</strong> mượn từ 03/11/2026 — hạn trả 10/12/2026.</div>` : ""}
        </div>` : "";

      tabHtml = `
        <div class="wh-search-bar">
          <input class="input" id="wh3dSearch" value="${esc(this.searchText)}" placeholder="Nhập mã minh chứng hoặc mã hộp (vd: H1.01.01.01, AUN-H01.01-M01, H03)..." />
          <button class="btn btn-primary" id="btnWhFind">Tìm vị trí</button>
          <button class="btn btn-outline" id="btnWhSync">Xác nhận đồng bộ CSDL</button>
        </div>
        ${bannerHtml}
        <div class="wh-3d-layout">
          <div class="wh-stage-card">
            <div class="wh-cam-bar">
              <div class="wh-cam-group">
                <button class="wh-cam-btn" data-cam="iso">Toàn cảnh</button>
                <button class="wh-cam-btn" data-cam="front">Chính diện</button>
                <button class="wh-cam-btn" data-cam="top">Nhìn từ trên</button>
                <button class="wh-cam-btn" data-cam="cab1">Tủ 1 (GD)</button>
                <button class="wh-cam-btn" data-cam="cab2">Tủ 2 (AUN)</button>
              </div>
              <div class="wh-cam-group">
                <button class="wh-cam-btn" data-cam="zoomIn">+</button>
                <button class="wh-cam-btn" data-cam="zoomOut">−</button>
              </div>
            </div>
            <div class="wh-viewport" id="whViewport">
              <div class="wh-scene" id="whScene" style="transform: scale(${this.cam.scale}) rotateX(${this.cam.rx}deg) rotateY(${this.cam.ry}deg);">
                <div class="wh-room-sign">KD-P101 – Phòng Đảm bảo chất lượng</div>
                <div class="wh-cabinets-row">
                  ${renderCabinet("Tủ 1", "KD-P101-T1", false)}
                  ${renderCabinet("Tủ 2", "KD-P101-T2", true)}
                </div>
              </div>
              <div class="wh-floor-hint">Kéo chuột để xoay 3D · Lăn chuột để phóng to/thu nhỏ · Bấm hộp để rút xem hồ sơ</div>
            </div>
          </div>

          <div class="wh-drawer">
            <div class="wh-drawer-head">
              <div style="display:flex;justify-content:space-between;align-items:center;">
                <strong class="mono" style="font-size:14px;color:var(--primary);">${esc(activeBox.id)}</strong>
                <span class="badge ${activeBox.status === "OPEN" ? "b-ok" : "b-gray"}">${esc(activeBox.status)} · ${boxEvs.length}/${activeBox.cap}</span>
              </div>
              <div style="margin-top:6px;padding:6px 8px;background:#EFF6FF;border-radius:6px;font-size:12px;color:#1E40AF;font-weight:600;">
                KD-P101 &gt; ${esc(activeBox.cab)} &gt; ${esc(activeBox.shelf)} &gt; ${esc(activeBox.comp)}
              </div>
              ${activeBorrow ? `<div class="wh-borrow-warn">Đang mượn: <strong>${esc(activeBorrow.borrower)}</strong> (hạn ${esc(activeBorrow.due)})</div>` : ""}
            </div>
            <div class="wh-drawer-body">
              <div style="font-size:11.5px;font-weight:700;color:var(--muted);margin-bottom:8px;">${boxEvs.length} MINH CHỨNG TRONG HỘP (KHÔNG CÓ QR)</div>
              ${boxEvs.slice(0, 12).map(e => `
                <div class="wh-ev-mini" data-wh-ev="${esc(e.id)}" data-wh-set="${esc(activeBox.setId)}">
                  <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:3px;">
                    <span class="mono" style="font-weight:700;color:var(--primary);font-size:11.5px;">${esc(e.code)}</span>
                    ${window.QemsStore.formatTag(e.format)}
                  </div>
                  <div style="font-size:12px;color:var(--text-2);line-height:1.35;">${esc(e.name.slice(0, 88))}${e.name.length > 88 ? "..." : ""}</div>
                </div>`).join("")}
            </div>
          </div>
        </div>`;
    } else if (this.tab === "cards") {
      tabHtml = `<div class="wh-card-grid">
        ${this.boxesMeta.map(b => {
          const cnt = this.getBoxEvidences(b).length;
          return `<div class="wh-box-card" data-jump-box="${esc(b.id)}">
            <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:6px;">
              <strong class="mono" style="color:var(--primary);">${esc(b.id)}</strong>
              <span class="badge ${b.status === "OPEN" ? "b-ok" : "b-gray"}">${esc(b.status)}</span>
            </div>
            <div style="font-size:12px;color:var(--text-2);">KD-P101 · ${esc(b.cab)} · ${esc(b.shelf)} · ${esc(b.comp)}</div>
            <div style="font-size:12px;color:var(--muted);margin-top:4px;">Sức chứa: <strong>${cnt}/${b.cap}</strong> hồ sơ</div>
          </div>`;
        }).join("")}
      </div>`;
    } else if (this.tab === "borrow") {
      tabHtml = `
        <div class="card">
          <div class="card-head"><span>Sổ mượn – trả hồ sơ vật lý</span><button class="btn btn-primary btn-sm" id="btnAddBorrow">+ Tạo phiếu mượn</button></div>
          <div class="tbl-wrap"><table class="tbl">
            <thead><tr><th>Mã phiếu</th><th>Người mượn</th><th>Hộp</th><th>Mã minh chứng</th><th>Ngày mượn</th><th>Hạn trả</th><th>Trạng thái</th></tr></thead>
            <tbody>
              ${this.borrows.map(p => `<tr>
                <td class="mono">${esc(p.id)}</td><td>${esc(p.borrower)}</td><td class="mono">${esc(p.boxId)}</td>
                <td class="mono" style="color:var(--primary);font-weight:600;">${esc(p.evCode)}</td>
                <td>${esc(p.from)}</td><td>${esc(p.due)}</td>
                <td><span class="badge ${p.status === "Đã trả" ? "b-ok" : "b-warn"}">${esc(p.status)}</span></td>
              </tr>`).join("")}
            </tbody>
          </table></div>
        </div>`;
    } else {
      tabHtml = `
        <div class="card">
          <div class="card-head"><span>Minh chứng dùng chung (Bản gốc &amp; Phiếu chỉ dẫn)</span></div>
          <div class="tbl-wrap"><table class="tbl">
            <thead><tr><th>Mã Bộ GD&amp;ĐT</th><th>Hộp lưu bản gốc</th><th>Mã AUN-QA</th><th>Hộp đặt phiếu chỉ dẫn</th></tr></thead>
            <tbody>
              <tr><td class="mono">H1.01.01.01</td><td class="mono" style="color:var(--primary);font-weight:600;">CNTT-GD-H01 (Tủ 1 &gt; Kệ 1 &gt; Ngăn 1)</td><td class="mono">AUN-H01.01-M01</td><td class="mono">CNTT-AUN-H01 (Tủ 2 &gt; Kệ 1 &gt; Ngăn 1)</td></tr>
              <tr><td class="mono">H2.02.01.01</td><td class="mono" style="color:var(--primary);font-weight:600;">CNTT-GD-H02 (Tủ 1 &gt; Kệ 1 &gt; Ngăn 2)</td><td class="mono">AUN-H02.01-M01</td><td class="mono">CNTT-AUN-H02 (Tủ 2 &gt; Kệ 1 &gt; Ngăn 2)</td></tr>
              <tr><td class="mono">H5.05.01.01</td><td class="mono" style="color:var(--primary);font-weight:600;">CNTT-GD-H05 (Tủ 1 &gt; Kệ 2 &gt; Ngăn 1)</td><td class="mono">AUN-H05.01-M01</td><td class="mono">CNTT-AUN-H05 (Tủ 2 &gt; Kệ 2 &gt; Ngăn 1)</td></tr>
            </tbody>
          </table></div>
        </div>`;
    }

    container.innerHTML = `
      <div class="page-head">
        <div class="page-title"><span>Kho vật lý</span><span class="badge b-gray">16 hộp · Không dùng mã QR</span></div>
      </div>
      <div class="tabs">
        <button class="tab-btn ${this.tab === "3d" ? "active" : ""}" data-whtab="3d">Sơ đồ 3D kho</button>
        <button class="tab-btn ${this.tab === "cards" ? "active" : ""}" data-whtab="cards">Thẻ hộp (16)</button>
        <button class="tab-btn ${this.tab === "borrow" ? "active" : ""}" data-whtab="borrow">Sổ mượn – trả</button>
        <button class="tab-btn ${this.tab === "shared" ? "active" : ""}" data-whtab="shared">Dùng chung</button>
      </div>
      ${tabHtml}
    `;

    // Bind tabs
    container.querySelectorAll("[data-whtab]").forEach(b => b.onclick = () => {
      this.tab = b.dataset.whtab;
      this.render(container, onOpenEvidence);
    });

    // Bind 3D interactions
    if (this.tab === "3d") {
      const scene = document.getElementById("whScene");
      const vp = document.getElementById("whViewport");
      const applyCam = () => {
        if (scene) scene.style.transform = `scale(${this.cam.scale.toFixed(2)}) rotateX(${this.cam.rx}deg) rotateY(${this.cam.ry}deg)`;
      };

      // Drag to rotate 3D
      let dragging = false, sx = 0, sy = 0, srx = 0, sry = 0;
      vp.onmousedown = (e) => {
        if (e.target.closest("[data-wh-box]")) return;
        dragging = true;
        sx = e.clientX; sy = e.clientY;
        srx = this.cam.rx; sry = this.cam.ry;
        scene.classList.add("dragging");
      };
      window.onmousemove = (e) => {
        if (!dragging) return;
        this.cam.ry = Math.max(-55, Math.min(55, sry + (e.clientX - sx) * 0.35));
        this.cam.rx = Math.max(-45, Math.min(25, srx - (e.clientY - sy) * 0.3));
        applyCam();
      };
      window.onmouseup = () => {
        if (!dragging) return;
        dragging = false;
        scene.classList.remove("dragging");
      };
      vp.onwheel = (e) => {
        e.preventDefault();
        this.cam.scale = Math.max(0.65, Math.min(1.45, this.cam.scale + (e.deltaY < 0 ? 0.08 : -0.08)));
        applyCam();
      };

      // Camera presets
      container.querySelectorAll("[data-cam]").forEach(b => b.onclick = () => {
        const mode = b.dataset.cam;
        if (mode === "iso") this.cam = { rx: -8, ry: -14, scale: 0.96 };
        else if (mode === "front") this.cam = { rx: 0, ry: 0, scale: 1.02 };
        else if (mode === "top") this.cam = { rx: -38, ry: 0, scale: 0.9 };
        else if (mode === "cab1") this.cam = { rx: -4, ry: 12, scale: 1.15 };
        else if (mode === "cab2") this.cam = { rx: -4, ry: -18, scale: 1.15 };
        else if (mode === "zoomIn") this.cam.scale = Math.min(1.45, this.cam.scale + 0.12);
        else if (mode === "zoomOut") this.cam.scale = Math.max(0.65, this.cam.scale - 0.12);
        applyCam();
      });

      // Click box
      container.querySelectorAll("[data-wh-box]").forEach(el => el.onclick = () => {
        this.selectedBoxId = el.dataset.whBox;
        this.render(container, onOpenEvidence);
      });

      // Search locate
      const doFind = () => {
        this.searchText = document.getElementById("wh3dSearch").value;
        const hit = this.findByQuery(this.searchText);
        this.foundResult = hit;
        if (hit) {
          this.selectedBoxId = hit.box.id;
          this.cam = hit.box.cab === "Tủ 1" ? { rx: -4, ry: 10, scale: 1.12 } : { rx: -4, ry: -14, scale: 1.12 };
          window.QemsStore.toast("Đã định vị hộp " + hit.box.id + " (" + hit.box.cab + " > " + hit.box.shelf + " > " + hit.box.comp + ")");
        } else if (this.searchText.trim()) {
          window.QemsStore.toast("Không tìm thấy mã minh chứng hoặc hộp phù hợp");
        }
        this.render(container, onOpenEvidence);
      };
      document.getElementById("btnWhFind").onclick = doFind;
      document.getElementById("wh3dSearch").onkeydown = (e) => { if (e.key === "Enter") doFind(); };
      document.getElementById("btnWhSync").onclick = () => window.QemsStore.toast("Đã xác nhận đồng bộ vị trí hộp " + activeBox.id + " với CSDL");

      // Click evidence inside drawer
      container.querySelectorAll("[data-wh-ev]").forEach(el => el.onclick = () => {
        if (typeof onOpenEvidence === "function") onOpenEvidence(el.dataset.whEv, el.dataset.whSet);
      });
    } else if (this.tab === "cards") {
      container.querySelectorAll("[data-jump-box]").forEach(el => el.onclick = () => {
        this.selectedBoxId = el.dataset.jumpBox;
        this.tab = "3d";
        this.render(container, onOpenEvidence);
      });
    } else if (this.tab === "borrow") {
      const btnAdd = document.getElementById("btnAddBorrow");
      if (btnAdd) btnAdd.onclick = () => {
        this.borrows.unshift({
          id: "PM-0" + (this.borrows.length + 1),
          borrower: window.QEMS_ROLES[window.STATE.role]?.userName || "KS. Dũng",
          boxId: activeBox.id,
          evCode: (boxEvs[0] && boxEvs[0].code) || "H1.01.01.01",
          from: "27/11/2026",
          due: "05/12/2026",
          status: "Đang mượn"
        });
        window.QemsStore.toast("Đã tạo phiếu mượn mới cho hộp " + activeBox.id);
        this.render(container, onOpenEvidence);
      };
    }
  }
};
