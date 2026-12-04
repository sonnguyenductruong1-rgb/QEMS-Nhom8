// Dữ liệu gốc QEMS (Kế thừa toàn bộ 10 minh chứng thực tế HCMUNRE & 8 hộp từ bài cũ)
// Các nhóm có thể mở đúng file này để thêm Ngành, CTĐT, Tiêu chí, Minh chứng, Hộp vật lý.
window.QEMS_DEFAULT_DB = {
  loggedIn: true,
  role: "ADMIN",
  activeMenu: "dashboard",
  selectedEvId: null,
  detailTab: "files",
  matrixTab: "MOET",
  warehouseTab: "cards",
  highlightBoxCode: "",
  filters: {
    level: "DH",
    major: "CNTT",
    program: "7480201_CHUAN",
    standardSet: "MOET"
  },
  levels: [
    { id: "DH", name: "Đại học" },
    { id: "THS", name: "Thạc sĩ" }
  ],
  majors: [
    { id: "CNTT", levelId: "DH", name: "Công nghệ thông tin" },
    { id: "HTTT", levelId: "DH", name: "Hệ thống thông tin" },
    { id: "KHMT", levelId: "THS", name: "Khoa học máy tính" }
  ],
  programs: [
    { id: "7480201_CHUAN", majorId: "CNTT", code: "7480201", name: "CNTT (Chuẩn)" },
    { id: "7480201_UD", majorId: "CNTT", code: "7480201-UD", name: "CNTT Ứng dụng" },
    { id: "7480104_CHUAN", majorId: "HTTT", code: "7480104", name: "HTTT (Chuẩn)" },
    { id: "8480101_THS", majorId: "KHMT", code: "8480101", name: "Thạc sĩ KHMT" }
  ],
  standardSets: [
    { id: "MOET", name: "Bộ GD&ĐT" },
    { id: "AUN", name: "AUN-QA" },
    { id: "ASIIN", name: "ASIIN" }
  ],
  standards: [
    { id: "S1", setId: "MOET", code: "TC 1", name: "Mục tiêu và chuẩn đầu ra" },
    { id: "S2", setId: "MOET", code: "TC 2", name: "Bản mô tả CTĐT" },
    { id: "S3", setId: "MOET", code: "TC 3", name: "Cấu trúc và nội dung" },
    { id: "S5", setId: "MOET", code: "TC 5", name: "Đánh giá người học" },
    { id: "S6", setId: "MOET", code: "TC 6", name: "Đội ngũ giảng viên" },
    { id: "S7", setId: "MOET", code: "TC 7", name: "Nhân viên và người học" },
    { id: "S8", setId: "MOET", code: "TC 8", name: "CSVC và kết quả đầu ra" },
    { id: "A1", setId: "AUN", code: "STD 1", name: "Expected Learning Outcomes" },
    { id: "A2", setId: "AUN", code: "STD 2", name: "Programme Structure" },
    { id: "A4", setId: "AUN", code: "STD 4", name: "Student Assessment" },
    { id: "A5", setId: "AUN", code: "STD 5", name: "Academic Staff" }
  ],
  criteria: [
    { id: "C11", stdId: "S1", setId: "MOET", code: "1.1", name: "Xây dựng mục tiêu & CĐR", crosswalk: "AUN 1.1" },
    { id: "C12", stdId: "S1", setId: "MOET", code: "1.2", name: "CĐR chung và chuyên môn", crosswalk: "AUN 1.2" },
    { id: "C21", stdId: "S2", setId: "MOET", code: "2.1", name: "Bản mô tả CTĐT công khai", crosswalk: "AUN 2.1" },
    { id: "C32", stdId: "S3", setId: "MOET", code: "3.2", name: "Đề cương chi tiết học phần", crosswalk: "AUN 2.1" },
    { id: "C51", stdId: "S5", setId: "MOET", code: "5.1", name: "Đánh giá theo CĐR (Rubrics)", crosswalk: "AUN 4.1" },
    { id: "C61", stdId: "S6", setId: "MOET", code: "6.1", name: "Đội ngũ giảng viên cơ hữu", crosswalk: "AUN 5.1" },
    { id: "C72", stdId: "S7", setId: "MOET", code: "7.2", name: "Cố vấn học tập & hỗ trợ SV", crosswalk: "AUN 6.2" },
    { id: "C81", stdId: "S8", setId: "MOET", code: "8.1", name: "Phòng thực hành & Thư viện số", crosswalk: "AUN 7.1" },
    { id: "AC11", stdId: "A1", setId: "AUN", code: "AUN 1.1", name: "Formulation of ELOs", crosswalk: "1.1" },
    { id: "AC12", stdId: "A1", setId: "AUN", code: "AUN 1.2", name: "Generic & Specific ELOs", crosswalk: "1.2" },
    { id: "AC21", stdId: "A2", setId: "AUN", code: "AUN 2.1", name: "Programme Specifications", crosswalk: "2.1" },
    { id: "AC41", stdId: "A4", setId: "AUN", code: "AUN 4.1", name: "Constructive Alignment", crosswalk: "5.1" },
    { id: "AC51", stdId: "A5", setId: "AUN", code: "AUN 5.1", name: "Academic Staff Competency", crosswalk: "6.1" }
  ],
  evidences: [
    {
      id: "EV1", code: "H1.01.01.01",
      name: "Quyết định ban hành Mục tiêu và Chuẩn đầu ra CTĐT ngành CNTT",
      nameEn: "Decision on Promulgating Programme Objectives and ELOs for Bachelor of IT",
      docNumber: "412/QĐ-ĐHTNMT", programId: "7480201_CHUAN",
      criteriaIds: ["C11", "C12", "AC11", "AC12"], format: "PDF",
      boxCode: "H01", sharedBoxes: ["H05"], version: "v2",
      status: "APPROVED", workflowStage: "Đã chốt", assignee: "KS. Dũng",
      dueDate: "2026-03-10", overdue: false, selectedForTranslate: true,
      contentVi: "QUYẾT ĐỊNH\nSố: 412/QĐ-ĐHTNMT — Trường ĐH Tài nguyên và Môi trường TP.HCM\n\nĐiều 1. Ban hành Mục tiêu đào tạo (POs) và 12 Chuẩn đầu ra (PLOs) CTĐT trình độ đại học ngành Công nghệ thông tin (Mã ngành: 7480201).\nĐiều 2. Khoa CNTT và Phòng KT&ĐBCL công bố công khai và tổ chức rà soát định kỳ.",
      contentEn: "DECISION No. 412/QD-DHTNMT — HCMUNRE\n\nArticle 1. Promulgate Programme Objectives (POs) and 12 Expected Learning Outcomes (PLOs) for the Bachelor of Information Technology programme (7480201).\nArticle 2. Faculty of IT and QA Office shall publish and review periodically.",
      versions: [
        { ver: "v2", cohort: "K2024–2028", file: "H1.01.01.01_QD_ChuanDauRa_v2.pdf", format: "PDF", date: "15/03/2026", by: "KS. Dũng" },
        { ver: "v1", cohort: "K2022–2026", file: "H1.01.01.01_QD_ChuanDauRa_v1.pdf", format: "PDF", date: "15/08/2024", by: "KS. Dũng" }
      ],
      logs: [
        { time: "15/03/2026 10:20", user: "TS. Dương Thị Thúy Nga", action: "Đã chốt", reason: "Đủ chữ ký & đối sánh TT 04/2025" },
        { time: "14/03/2026 15:00", user: "KS. Dũng", action: "Tải lên v2", reason: "Cập nhật chuẩn đầu ra khóa mới" }
      ]
    },
    {
      id: "EV2", code: "H1.01.01.02",
      name: "Biên bản họp Hội đồng Khoa học và Đào tạo thông qua Chuẩn đầu ra",
      nameEn: "Minutes of Science and Training Council Meeting Approving ELOs",
      docNumber: "18/BB-HĐKHĐT", programId: "7480201_CHUAN",
      criteriaIds: ["C11", "AC11"], format: "DOCX",
      boxCode: "H01", sharedBoxes: [], version: "v1",
      status: "APPROVED", workflowStage: "Đã chốt", assignee: "KS. Dũng",
      dueDate: "2026-03-12", overdue: false, selectedForTranslate: false,
      contentVi: "BIÊN BẢN HỌP HỘI ĐỒNG KHOA HỌC VÀ ĐÀO TẠO\nSố: 18/BB-HĐKHĐT\n\nHội đồng đã rà soát và biểu quyết 100% thông qua bộ Chuẩn đầu ra ngành Công nghệ thông tin.",
      contentEn: "MINUTES OF SCIENCE AND TRAINING COUNCIL (No. 18/BB-HDKHDT)\n\nThe Council unanimously voted (100%) to approve the IT Programme ELOs.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H1.01.01.02_BienBan_v1.docx", format: "DOCX", date: "20/07/2024", by: "KS. Dũng" }],
      logs: [{ time: "22/07/2024 09:30", user: "PGS.TS. Trưởng khoa CNTT", action: "Đã chốt", reason: "Đúng thể thức hành chính" }]
    },
    {
      id: "EV3", code: "H1.01.01.03",
      name: "Báo cáo khảo sát doanh nghiệp và cựu sinh viên về Chuẩn đầu ra",
      nameEn: "Synthesis Report on Employer and Alumni Survey Regarding ELOs",
      docNumber: "85/BC-KCNTT", programId: "7480201_CHUAN",
      criteriaIds: ["C11", "C12", "AC11", "AC12"], format: "PDF",
      boxCode: "H01", sharedBoxes: [], version: "v1",
      status: "APPROVED", workflowStage: "Đã chốt", assignee: "KS. Dũng",
      dueDate: "2026-03-15", overdue: false, selectedForTranslate: false,
      contentVi: "BÁO CÁO TỔNG HỢP KHẢO SÁT CÁC BÊN LIÊN QUAN\nTổng hợp 185 phiếu doanh nghiệp CNTT và 320 cựu sinh viên (94.6% đồng thuận).",
      contentEn: "STAKEHOLDER SURVEY SYNTHESIS REPORT\nCovering 185 IT enterprises and 320 alumni (94.6% agreement).",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H1.01.01.03_KhaoSat_v1.pdf", format: "PDF", date: "10/06/2024", by: "KS. Dũng" }],
      logs: [{ time: "12/06/2024 14:10", user: "TS. Dương Thị Thúy Nga", action: "Đã chốt", reason: "Số liệu khảo sát hợp lệ" }]
    },
    {
      id: "EV4", code: "H2.02.01.01",
      name: "Quyết định ban hành Bản mô tả CTĐT và Khung chương trình (150 TC)",
      nameEn: "Decision on Promulgating Programme Specification (150 Credits)",
      docNumber: "508/QĐ-ĐHTNMT", programId: "7480201_CHUAN",
      criteriaIds: ["C21", "AC21"], format: "DOCX",
      boxCode: "H02", sharedBoxes: ["H03"], version: "v1",
      status: "APPROVED", workflowStage: "Đã chốt", assignee: "ThS. Sơn",
      dueDate: "2026-03-15", overdue: false, selectedForTranslate: true,
      contentVi: "QUYẾT ĐỊNH BAN HÀNH BẢN MÔ TẢ CHƯƠNG TRÌNH ĐÀO TẠO\nNgành Công nghệ thông tin — 150 tín chỉ, gồm khối đại cương, cơ sở ngành và chuyên ngành.",
      contentEn: "PROGRAMME SPECIFICATION (150 CREDITS)\nBachelor of Information Technology covering general, core, and specialized courses.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H2.02.01.01_BanMoTa_v1.docx", format: "DOCX", date: "05/09/2024", by: "ThS. Sơn" }],
      logs: [{ time: "08/09/2024 11:00", user: "PGS.TS. Trưởng khoa CNTT", action: "Đã chốt", reason: "Đầy đủ phụ lục khung CTĐT" }]
    },
    {
      id: "EV5", code: "H3.03.02.01",
      name: "Bộ Đề cương chi tiết 62 học phần tích hợp Ma trận CLO–PLO",
      nameEn: "Complete Set of 62 Course Syllabi with CLO–PLO Matrix",
      docNumber: "112/ĐCHP-CNTT", programId: "7480201_CHUAN",
      criteriaIds: ["C32", "AC21"], format: "PDF",
      boxCode: "H03", sharedBoxes: [], version: "v1",
      status: "APPROVED", workflowStage: "Đã chốt", assignee: "ThS. Sơn",
      dueDate: "2026-03-18", overdue: false, selectedForTranslate: false,
      contentVi: "BỘ ĐỀ CƯƠNG CHI TIẾT 62 HỌC PHẦN\nTrình bày đầy đủ mục tiêu học phần (CLOs), ma trận đóng góp PLO và kế hoạch giảng dạy 15 tuần.",
      contentEn: "COMPLETE SET OF 62 COURSE SYLLABI\nDetailing CLOs, CLO-PLO alignment matrix, and 15-week teaching plans.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H3.03.02.01_DeCuong62HP_v1.pdf", format: "PDF", date: "12/09/2024", by: "ThS. Sơn" }],
      logs: [{ time: "15/09/2024 16:00", user: "PGS.TS. Trưởng khoa CNTT", action: "Đã chốt", reason: "Đủ 62/62 đề cương" }]
    },
    {
      id: "EV6", code: "H5.05.01.01",
      name: "Quy chế đào tạo và Quy định đánh giá kết quả học tập theo Rubrics",
      nameEn: "Academic Regulations and Outcome-Based Assessment Rubrics",
      docNumber: "789/QĐ-ĐHTNMT", programId: "7480201_CHUAN",
      criteriaIds: ["C51", "AC41"], format: "PDF",
      boxCode: "H05", sharedBoxes: [], version: "v1",
      status: "APPROVED", workflowStage: "Đoàn góp ý", assignee: "KS. Nam",
      dueDate: "2026-03-20", overdue: false, selectedForTranslate: false,
      contentVi: "QUY CHẾ ĐÀO TẠO VÀ ĐÁNH GIÁ NGƯỜI HỌC\nQuy định ma trận đề thi, ngân hàng câu hỏi và thang điểm Rubrics đồ án môn học.",
      contentEn: "STUDENT ASSESSMENT REGULATIONS\nExam blueprints, question banks, and project rubrics aligned with ELOs.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H5.05.01.01_Rubrics_v1.pdf", format: "PDF", date: "01/10/2024", by: "KS. Nam" }],
      logs: [{ time: "12/03/2026 16:30", user: "PGS.TS. Trần Văn Đánh Giá", action: "Đoàn góp ý", reason: "Bổ sung minh họa phiếu chấm đồ án" }]
    },
    {
      id: "EV7", code: "H6.06.01.01",
      name: "Danh sách cơ hữu và Hồ sơ năng lực đội ngũ Giảng viên Khoa CNTT",
      nameEn: "Roster and Competency Profiles of Full-time IT Faculty",
      docNumber: "204/DS-TCCB", programId: "7480201_CHUAN",
      criteriaIds: ["C61", "AC51"], format: "PDF",
      boxCode: "H06", sharedBoxes: [], version: "v1",
      status: "APPROVED", workflowStage: "Đã chốt", assignee: "ThS. Sơn",
      dueDate: "2026-03-20", overdue: false, selectedForTranslate: false,
      contentVi: "HỒ SƠ NĂNG LỰC ĐỘI NGŨ GIẢNG VIÊN CƠ HỮU\nThống kê tỷ lệ Tiến sĩ, Thạc sĩ và lý lịch khoa học giảng viên Khoa CNTT.",
      contentEn: "FULL-TIME FACULTY PROFILES\nPhD/Master ratios and academic CVs of the Faculty of IT.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H6.06.01.01_GiangVien_v1.pdf", format: "PDF", date: "15/10/2025", by: "ThS. Sơn" }],
      logs: [{ time: "18/10/2025 10:00", user: "TS. Dương Thị Thúy Nga", action: "Đã chốt", reason: "Đã ẩn thông tin cá nhân nhạy cảm" }]
    },
    {
      id: "EV8", code: "H8.08.01.01",
      name: "Báo cáo kiểm kê Phòng máy thực hành, Server AI và Thư viện số",
      nameEn: "Inventory Report on Computer Labs, AI Servers, and Digital Library",
      docNumber: "310/BC-TTTV", programId: "7480201_CHUAN",
      criteriaIds: ["C81"], format: "PDF",
      boxCode: "H08", sharedBoxes: [], version: "v1",
      status: "APPROVED", workflowStage: "Đã chốt", assignee: "KS. Nam",
      dueDate: "2026-03-22", overdue: false, selectedForTranslate: false,
      contentVi: "BÁO CÁO KIỂM KÊ CƠ SỞ VẬT CHẤT\nDanh mục 8 phòng máy thực hành cấu hình cao, cụm máy chủ GPU và thư viện số IEEE/Springer.",
      contentEn: "FACILITIES INVENTORY REPORT\n8 high-performance computer labs, GPU server cluster, and digital library.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H8.08.01.01_CSVC_v1.pdf", format: "PDF", date: "20/11/2025", by: "KS. Nam" }],
      logs: [{ time: "22/11/2025 09:00", user: "PGS.TS. Trưởng khoa CNTT", action: "Đã chốt", reason: "Khớp biên bản kiểm kê" }]
    },
    {
      id: "EV9", code: "H7.07.02.01",
      name: "Báo cáo hoạt động Cố vấn học tập và Hỗ trợ sinh viên NCKH",
      nameEn: "Report on Academic Advising and Student Research Support",
      docNumber: "145/BC-CTSV", programId: "7480201_CHUAN",
      criteriaIds: ["C72"], format: "DOCX",
      boxCode: "H07", sharedBoxes: [], version: "v1",
      status: "PENDING", workflowStage: "Khoa duyệt", assignee: "KS. Dũng",
      dueDate: "2026-03-28", overdue: false, selectedForTranslate: false,
      contentVi: "BÁO CÁO CÔNG TÁC CỐ VẤN HỌC TẬP VÀ HỖ TRỢ SINH VIÊN\nTổng kết đề tài NCKH sinh viên và hoạt động hỗ trợ khởi nghiệp Khoa CNTT.",
      contentEn: "STUDENT ADVISING AND RESEARCH SUPPORT REPORT\nSummary of student research projects and startup activities.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H7.07.02.01_CoVanHT_v1.docx", format: "DOCX", date: "05/12/2025", by: "KS. Dũng" }],
      logs: [{ time: "01/03/2026 10:00", user: "KS. Dũng", action: "Khoa duyệt", reason: "Gửi duyệt cấp Khoa" }]
    },
    {
      id: "EV10", code: "H8.08.05.01",
      name: "Báo cáo tỷ lệ sinh viên tốt nghiệp và có việc làm trong 12 tháng",
      nameEn: "Summary Report on Graduation and 12-Month Employment Rate",
      docNumber: "92/TK-KTĐBCL", programId: "7480201_CHUAN",
      criteriaIds: ["C81"], format: "DOCX",
      boxCode: "H08", sharedBoxes: [], version: "v1",
      status: "NEEDS_FIX", workflowStage: "Cần sửa", assignee: "",
      dueDate: "2026-02-28", overdue: true, selectedForTranslate: false,
      contentVi: "BÁO CÁO TỶ LỆ TỐT NGHIỆP VÀ VIỆC LÀM\nThống kê tỷ lệ sinh viên ngành CNTT có việc làm đúng chuyên ngành sau 12 tháng.",
      contentEn: "GRADUATION AND EMPLOYMENT RATE REPORT\n12-month post-graduation employment statistics for IT graduates.",
      versions: [{ ver: "v1", cohort: "K2024–2028", file: "H8.08.05.01_ViecLam_v1.docx", format: "DOCX", date: "18/01/2026", by: "KS. Dũng" }],
      logs: [{ time: "05/03/2026 11:30", user: "PGS.TS. Trưởng khoa CNTT", action: "Cần sửa", reason: "Bổ sung số liệu khóa tốt nghiệp gần nhất" }]
    }
  ],
  boxes: [
    { code: "H01", std: "TC 1", room: "P.A205", cabinet: "Tủ A", shelf: "Kệ 1", slot: "Ngăn 1", capacity: 30, status: "OPEN" },
    { code: "H02", std: "TC 2", room: "P.A205", cabinet: "Tủ A", shelf: "Kệ 1", slot: "Ngăn 2", capacity: 30, status: "OPEN" },
    { code: "H03", std: "TC 3", room: "P.A205", cabinet: "Tủ A", shelf: "Kệ 2", slot: "Ngăn 1", capacity: 30, status: "SEALED" },
    { code: "H04", std: "TC 4", room: "P.A205", cabinet: "Tủ A", shelf: "Kệ 2", slot: "Ngăn 2", capacity: 30, status: "OPEN" },
    { code: "H05", std: "TC 5", room: "P.B102", cabinet: "Tủ B", shelf: "Kệ 1", slot: "Ngăn 1", capacity: 30, status: "OPEN" },
    { code: "H06", std: "TC 6", room: "P.B102", cabinet: "Tủ B", shelf: "Kệ 1", slot: "Ngăn 2", capacity: 30, status: "SEALED" },
    { code: "H07", std: "TC 7", room: "P.B102", cabinet: "Tủ B", shelf: "Kệ 2", slot: "Ngăn 1", capacity: 30, status: "OPEN" },
    { code: "H08", std: "TC 8", room: "P.B102", cabinet: "Tủ B", shelf: "Kệ 2", slot: "Ngăn 2", capacity: 30, status: "ARCHIVED" }
  ],
  loans: [
    { id: "PM-01", borrower: "KS. Dũng", target: "H01 / H1.01.01.01", dueDate: "2026-03-25", status: "Đang mượn" },
    { id: "PM-02", borrower: "ThS. Sơn", target: "H02 / H2.02.01.01", dueDate: "2026-03-10", status: "Đã trả" }
  ],
  glossary: [
    { vi: "Chuẩn đầu ra CTĐT", en: "Expected Learning Outcomes (ELOs / PLOs)" },
    { vi: "Bản mô tả CTĐT", en: "Programme Specification" },
    { vi: "Đề cương chi tiết học phần", en: "Course Syllabus" },
    { vi: "Đánh giá kết quả học tập", en: "Student Assessment" },
    { vi: "Đoàn đánh giá ngoài", en: "External Assessment Team" }
  ],
  users: [
    { id: 1, name: "TS. Dương Thị Thúy Nga", username: "admin", role: "ADMIN", scope: "Toàn trường", expiresAt: "Không giới hạn", active: true },
    { id: 2, name: "PGS.TS. Trưởng khoa CNTT", username: "dean.cntt", role: "DEAN", scope: "Ngành CNTT", expiresAt: "31/12/2027", active: true },
    { id: 3, name: "KS. Dũng", username: "gv.dung", role: "LECTURER", scope: "CNTT (Chuẩn) · H01", expiresAt: "31/12/2026", active: true },
    { id: 4, name: "ThS. Sơn", username: "gv.son", role: "LECTURER", scope: "CNTT (Chuẩn) · H02–H06", expiresAt: "31/12/2026", active: true },
    { id: 5, name: "PGS.TS. Trần Văn Đánh Giá", username: "assessor", role: "ASSESSOR", scope: "CNTT (Chuẩn) · Chỉ đọc", expiresAt: "30/06/2026", active: true }
  ]
};
