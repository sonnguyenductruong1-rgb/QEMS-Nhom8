// QEMS v6.0 Store — Quản lý trạng thái localStorage & nạp dữ liệu thực từ danh_muc_minh_chung.json
window.QEMS_STORAGE_KEY = "QEMS_V6_REAL_CATALOG_STATE";

window.QemsStore = {
  getDefaultState() {
    return {
      role: "ADMIN",
      selectedEvId: null,
      detailTab: "files",
      filters: {
        level: "DH",
        major: "CNTT",
        program: "7480201_CHUAN",
        standardSet: "MOET_2025"
      },
      statusOverrides: {},
      assigneeOverrides: {},
      boxOverrides: {},
      logs: [
        { time: "27/11/2026 09:15", user: "TS. Dương Thị Thúy Nga", action: "Phê duyệt H1.01.01.01 (v2)", target: "H1.01.01.01" },
        { time: "26/11/2026 16:40", user: "KS. Dũng", action: "Tải lên bản thảo H1.01.02.01 (PDF)", target: "H1.01.02.01" },
        { time: "25/11/2026 14:10", user: "ThS. Nam", action: "Cập nhật vị trí hộp vật lý H02", target: "H2.02.01.01" }
      ],
      boxes: [
        { code: "H01", room: "Phòng B1.02", shelf: "Kệ A1", count: 22, status: "Đang lưu" },
        { code: "H02", room: "Phòng B1.02", shelf: "Kệ A1", count: 19, status: "Đang lưu" },
        { code: "H03", room: "Phòng B1.02", shelf: "Kệ A2", count: 21, status: "Đang lưu" },
        { code: "H04", room: "Phòng B1.02", shelf: "Kệ A2", count: 20, status: "Đang lưu" },
        { code: "H05", room: "Phòng B1.02", shelf: "Kệ B1", count: 24, status: "Đang lưu" },
        { code: "H06", room: "Phòng B1.02", shelf: "Kệ B1", count: 18, status: "Đang lưu" },
        { code: "H07", room: "Phòng B1.02", shelf: "Kệ B2", count: 20, status: "Đang lưu" },
        { code: "H08", room: "Phòng B1.02", shelf: "Kệ B2", count: 18, status: "Đang lưu" }
      ],
      users: [
        { name: "TS. Dương Thị Thúy Nga", email: "nga.dtt@hcmunre.edu.vn", role: "ADMIN", unit: "Khoa CNTT", active: true },
        { name: "PGS.TS. Trưởng khoa CNTT", email: "truongkhoa.cntt@hcmunre.edu.vn", role: "DEAN", unit: "Khoa CNTT", active: true },
        { name: "KS. Dũng", email: "dung.ks@hcmunre.edu.vn", role: "LECTURER", unit: "Bộ môn CNPM", active: true },
        { name: "ThS. Nam", email: "nam.ths@hcmunre.edu.vn", role: "LECTURER", unit: "Bộ môn HTTT", active: true },
        { name: "ThS. Sơn", email: "son.ths@hcmunre.edu.vn", role: "LECTURER", unit: "Bộ môn MMT", active: true },
        { name: "PGS.TS. Trần Văn Đánh Giá", email: "assessor@cea.vn", role: "ASSESSOR", unit: "Đoàn ĐGN", active: true }
      ]
    };
  },

  get() {
    try {
      const raw = localStorage.getItem(window.QEMS_STORAGE_KEY);
      if (!raw) return this.getDefaultState();
      const parsed = JSON.parse(raw);
      return Object.assign(this.getDefaultState(), parsed);
    } catch (e) {
      return this.getDefaultState();
    }
  },

  save(state) {
    try { localStorage.setItem(window.QEMS_STORAGE_KEY, JSON.stringify(state)); } catch (e) {}
  },

  async ensureCatalogLoaded() {
    if (window.QEMS_CATALOG_DATA) return window.QEMS_CATALOG_DATA;
    try {
      const res = await fetch("../src/data/danh_muc_minh_chung.json");
      if (res.ok) {
        window.QEMS_CATALOG_DATA = await res.json();
        return window.QEMS_CATALOG_DATA;
      }
    } catch (e) {}
    return { MOET_2025: { standards: [] }, AUN_QA_4_0: { standards: [] } };
  },

  getRawDataset(setId) {
    const db = window.QEMS_CATALOG_DATA || {};
    if (setId === "MOET_2025" || setId === "MOET") return db.MOET_2025 || { id: "MOET_2025", name: "Bộ GD&ĐT (TT 04/2025)", standards: [] };
    if (setId === "AUN_QA_4_0" || setId === "AUN") return db.AUN_QA_4_0 || { id: "AUN_QA_4_0", name: "AUN-QA v4.0", standards: [] };
    return { id: "ASIIN", name: "ASIIN", totalStandards: 0, totalCriteria: 0, totalEvidences: 0, standards: [] };
  },

  // Lọc dữ liệu theo Bộ tiêu chuẩn + Phân quyền (Admin/Trưởng khoa: full; Giảng viên: chỉ mục được phân công; ĐGN: chỉ Đã duyệt hoặc Read-only)
  getFilteredTree(state) {
    const ds = this.getRawDataset(state.filters.standardSet);
    const isLecturer = state.role === "LECTURER";
    const isAssessor = state.role === "ASSESSOR";
    const myName = window.QEMS_ROLES.LECTURER.userName;
    const isOtherProgram = state.filters.program !== "7480201_CHUAN";

    const outStandards = [];
    (ds.standards || []).forEach(std => {
      const outCriteria = [];
      (std.criteria || []).forEach(crit => {
        const outEvs = [];
        (crit.evidences || []).forEach(ev => {
          const item = Object.assign({}, ev);
          if (state.statusOverrides && state.statusOverrides[item.id]) item.status = state.statusOverrides[item.id];
          if (state.assigneeOverrides && state.assigneeOverrides[item.id]) item.assignee = state.assigneeOverrides[item.id];
          if (state.boxOverrides && state.boxOverrides[item.id]) item.box = state.boxOverrides[item.id];
          if (isOtherProgram && item.status === "Đã duyệt") item.status = "Đang soạn";

          if (isLecturer && item.assignee !== myName) return;
          if (isAssessor && item.status !== "Đã duyệt") return;
          outEvs.push(item);
        });
        if (outEvs.length > 0) {
          outCriteria.push(Object.assign({}, crit, { evidences: outEvs }));
        }
      });
      if (outCriteria.length > 0) {
        outStandards.push(Object.assign({}, std, { criteria: outCriteria }));
      }
    });
    return { dataset: ds, standards: outStandards };
  },

  flattenEvidences(standards) {
    const list = [];
    standards.forEach(s => {
      s.criteria.forEach(c => {
        c.evidences.forEach(e => {
          list.push(Object.assign({}, e, { stdCode: s.code, stdName: s.name, critCode: c.code, critName: c.name }));
        });
      });
    });
    return list;
  },

  findEvidenceById(state, evId) {
    const { standards } = this.getFilteredTree(state);
    for (const s of standards) {
      for (const c of s.criteria) {
        for (const e of c.evidences) {
          if (e.id === evId) return Object.assign({}, e, { stdCode: s.code, stdName: s.name, critCode: c.code, critName: c.name });
        }
      }
    }
    return null;
  },

  statusBadge(st) {
    if (st === "Đã duyệt") return '<span class="badge b-ok">Đã duyệt</span>';
    if (st === "Chờ duyệt") return '<span class="badge b-warn">Chờ duyệt</span>';
    if (st === "Đang soạn") return '<span class="badge b-info">Đang soạn</span>';
    return '<span class="badge b-gray">Chưa có</span>';
  },

  statusDot(st) {
    if (st === "Đã duyệt") return "dot-ok";
    if (st === "Chờ duyệt") return "dot-warn";
    if (st === "Đang soạn") return "dot-info";
    return "dot-gray";
  },

  formatTag(fmt) {
    return fmt === "DOCX"
      ? '<span class="fmt-tag fmt-docx">.docx</span>'
      : '<span class="fmt-tag fmt-pdf">.pdf</span>';
  },

  esc(s) {
    return String(s == null ? "" : s)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;");
  },

  toast(msg) {
    let box = document.getElementById("toastBox");
    if (!box) {
      box = document.createElement("div");
      box.id = "toastBox";
      box.className = "toast-box";
      document.body.appendChild(box);
    }
    const el = document.createElement("div");
    el.className = "toast";
    el.textContent = msg;
    box.appendChild(el);
    setTimeout(() => el.remove(), 2600);
  }
};
