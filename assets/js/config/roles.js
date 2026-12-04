// Cấu hình Vai trò & Phân quyền Menu (Mở file này để tự sửa quyền tại local)
window.QEMS_ROLES = {
  ADMIN: {
    id: "ADMIN",
    label: "Admin",
    userName: "TS. Dương Thị Thúy Nga",
    menus: ["dashboard", "catalog", "assignment", "approval", "editor", "matrix", "warehouse", "programs", "rbac"]
  },
  DEAN: {
    id: "DEAN",
    label: "Trưởng khoa",
    userName: "PGS.TS. Trưởng khoa CNTT",
    menus: ["dashboard", "catalog", "assignment", "approval", "editor", "matrix", "warehouse"]
  },
  LECTURER: {
    id: "LECTURER",
    label: "Giảng viên",
    userName: "KS. Dũng",
    menus: ["dashboard", "catalog", "assignment", "editor", "warehouse"]
  },
  ASSESSOR: {
    id: "ASSESSOR",
    label: "Đoàn đánh giá ngoài",
    userName: "PGS.TS. Trần Văn Đánh Giá",
    menus: []
  }
};
