-- =============================================================================
-- QEMS SEED DATA (DỮ LIỆU MẪU THỰC TẾ KIỂM THỬ & DEMO TRƯỚC GIẢNG VIÊN)
-- Bao gồm: Đơn vị HCMUNRE, CTĐT CNTT (7480201) & HTTT (7480104),
-- 7 Tài khoản theo vai trò (Super Admin TS. Dương Thị Thúy Nga, Đoàn ĐGN...),
-- Bộ tiêu chuẩn Bộ GD&ĐT (TT 04/2025/TT-BGDĐT) & AUN-QA v4.0,
-- Kho vật lý 4 cấp, 8 Hộp minh chứng (H01-H08), 16 Minh chứng thực tế & Audit Log
-- =============================================================================

BEGIN;

-- 1. Đơn vị tổ chức (org_unit)
INSERT INTO org_unit (id, code, name, unit_type, parent_id) VALUES
(1, 'HCMUNRE', 'Trường Đại học Tài nguyên và Môi trường TP.HCM', 'UNIVERSITY', NULL),
(2, 'KHOA_CNTT', 'Khoa Công nghệ thông tin', 'FACULTY', 1),
(3, 'PHONG_KTDBCL', 'Phòng Khảo thí và Đảm bảo chất lượng', 'DEPARTMENT', 1),
(4, 'PHONG_DT', 'Phòng Đào tạo', 'DEPARTMENT', 1),
(5, 'TRUNG_TAM_TV', 'Trung tâm Thông tin - Thư viện', 'CENTER', 1);

-- 2. Chương trình đào tạo (training_program)
INSERT INTO training_program (id, code, name, name_en, degree_level, org_unit_id) VALUES
(1, '7480201', 'Công nghệ thông tin', 'Information Technology', 'BACHELOR', 2),
(2, '7480104', 'Hệ thống thông tin', 'Information Systems', 'BACHELOR', 2);

-- 3. Danh mục Vai trò (role)
INSERT INTO role (id, code, name, description, can_download_pdf, require_watermark) VALUES
(1, 'SUPER_ADMIN', 'Quản trị tối cao (Giảng viên / Super Admin)', 'Toàn quyền hệ thống, phê duyệt cấu hình và giám sát 9 phân hệ', TRUE, FALSE),
(2, 'QA_MANAGER', 'Quản lý Đảm bảo chất lượng (Phòng KT&ĐBCL)', 'Quản lý bộ tiêu chuẩn, duyệt hồ sơ minh chứng, mở cổng ĐGN', TRUE, FALSE),
(3, 'PROGRAM_COORDINATOR', 'Điều phối viên CTĐT (Khoa CNTT)', 'Quản lý danh mục minh chứng, ma trận và tiến độ CTĐT', TRUE, FALSE),
(4, 'EVIDENCE_COLLECTOR', 'Cán bộ thu thập & biên tập minh chứng', 'Tạo lập Word/PDF, tải lên phiên bản mới, gán tiêu chí', TRUE, FALSE),
(5, 'ARCHIVE_KEEPER', 'Cán bộ quản lý Kho & Hộp vật lý', 'Quản lý phòng/tủ/kệ/ngăn, in QR, xác nhận chuyển hộp giấy', FALSE, TRUE),
(6, 'REVIEWER_APPROVER', 'Cán bộ thẩm định & phê duyệt', 'Kiểm tra tính hợp lệ, phê duyệt hoặc trả về phiên bản minh chứng', TRUE, FALSE),
(7, 'EXTERNAL_ASSESSOR', 'Thành viên Đoàn đánh giá ngoài', 'Truy cập Cổng chỉ đọc (Read-only), xem PDF có Watermark, ghi chú cá nhân', FALSE, TRUE);

-- 4. Tài khoản người dùng (app_user) - Bao gồm tài khoản còn hạn và hết hạn của Đoàn ĐGN
INSERT INTO app_user (id, username, email, full_name, password_hash, org_unit_id, account_type, is_superuser, is_active, valid_from, valid_until) VALUES
(1, 'superadmin.nga', 'dttnga@hcmunre.edu.vn', 'TS. Dương Thị Thúy Nga (Super Admin)', 'pbkdf2_sha256$600000$qems2026$hash1', 2, 'INTERNAL', TRUE, TRUE, '2025-01-01 00:00:00+07', NULL),
(2, 'qa.manager', 'qamanager@hcmunre.edu.vn', 'ThS. Nguyễn Thị Diệu Hiền (Quản lý ĐBCL)', 'pbkdf2_sha256$600000$qems2026$hash2', 3, 'INTERNAL', FALSE, TRUE, '2025-01-01 00:00:00+07', NULL),
(3, 'staff.dung', 'dung.nhom8@hcmunre.edu.vn', 'KS. Dũng (Cán bộ Minh chứng - Nhóm 8)', 'pbkdf2_sha256$600000$qems2026$hash3', 2, 'INTERNAL', FALSE, TRUE, '2025-01-01 00:00:00+07', NULL),
(4, 'keeper.nam', 'nam.nhom8@hcmunre.edu.vn', 'KS. Nam (Thủ kho Hộp vật lý - Nhóm 8)', 'pbkdf2_sha256$600000$qems2026$hash4', 3, 'INTERNAL', FALSE, TRUE, '2025-01-01 00:00:00+07', NULL),
(5, 'reviewer.son', 'son.nhom8@hcmunre.edu.vn', 'ThS. Sơn (Cán bộ Thẩm định - Nhóm 8)', 'pbkdf2_sha256$600000$qems2026$hash5', 2, 'INTERNAL', FALSE, TRUE, '2025-01-01 00:00:00+07', NULL),
(6, 'assessor.active', 'chair.assessor@cea.edu.vn', 'PGS.TS. Trần Văn Đánh Giá (Trưởng Đoàn ĐGN - Còn hạn)', 'pbkdf2_sha256$600000$qems2026$hash6', NULL, 'EXTERNAL_ASSESSOR', FALSE, TRUE, '2026-01-01 00:00:00+07', '2026-12-31 23:59:59+07'),
(7, 'assessor.expired', 'member.expired@aunsec.org', 'Dr. Somchai Prasert (Thành viên Đoàn ĐGN - Đã hết hạn)', 'pbkdf2_sha256$600000$qems2026$hash7', NULL, 'EXTERNAL_ASSESSOR', FALSE, TRUE, '2025-01-01 00:00:00+07', '2025-12-31 23:59:59+07');

-- 5. Nhóm công tác (work_group & work_group_member)
INSERT INTO work_group (id, code, name) VALUES
(1, 'NHOM_01', 'Nhóm 1 - Danh mục tiêu chuẩn Bộ GD&ĐT và AUN-QA'),
(2, 'NHOM_02', 'Nhóm 2 - Cơ sở dữ liệu PostgreSQL và tích hợp'),
(3, 'NHOM_03', 'Nhóm 3 - Tạo lập, chỉnh sửa và quản lý tập tin minh chứng'),
(4, 'NHOM_04', 'Nhóm 4 - Hộp minh chứng điện tử và vật lý'),
(5, 'NHOM_05', 'Nhóm 5 - Danh mục và liên kết minh chứng'),
(6, 'NHOM_06', 'Nhóm 6 - Tài khoản, phân quyền và phê duyệt'),
(7, 'NHOM_07', 'Nhóm 7 - Ma trận minh chứng và báo cáo'),
(8, 'NHOM_08', 'Nhóm 8 - Giao diện Web và Cổng đoàn kiểm định (Dũng, Nam, Sơn)'),
(9, 'NHOM_09', 'Nhóm 9 - Chuyển đổi ngôn ngữ Anh - Việt');

-- 6. Bộ tiêu chuẩn & Phiên bản (standard_set & standard_set_version)
INSERT INTO standard_set (id, code, name, issuing_agency) VALUES
(1, 'MOET', 'Bộ tiêu chuẩn đánh giá chất lượng CTĐT các trình độ của giáo dục đại học', 'Bộ Giáo dục và Đào tạo'),
(2, 'AUN-QA', 'AUN-QA Programme Assessment Standards', 'ASEAN University Network');

INSERT INTO standard_set_version (id, set_id, version_code, effective_date, status) VALUES
(1, 1, 'TT 04/2025/TT-BGDĐT', '2025-04-04', 'ACTIVE'),
(2, 2, 'AUN-QA Version 4.0', '2020-10-01', 'ACTIVE');

-- 7. Danh mục 8 Tiêu chuẩn Bộ GD&ĐT và 8 Tiêu chuẩn AUN-QA (standard)
INSERT INTO standard (id, version_id, code, order_no, name, name_en) VALUES
(1, 1, 'MOET-TC1', 1, 'Tiêu chuẩn 1: Mục tiêu và chuẩn đầu ra của chương trình đào tạo', 'Standard 1: Objectives and Expected Learning Outcomes'),
(2, 1, 'MOET-TC2', 2, 'Tiêu chuẩn 2: Bản mô tả chương trình đào tạo', 'Standard 2: Programme Specification'),
(3, 1, 'MOET-TC3', 3, 'Tiêu chuẩn 3: Cấu trúc và nội dung chương trình dạy học', 'Standard 3: Programme Structure and Content'),
(4, 1, 'MOET-TC4', 4, 'Tiêu chuẩn 4: Phương pháp tiếp cận trong dạy và học', 'Standard 4: Teaching and Learning Approach'),
(5, 1, 'MOET-TC5', 5, 'Tiêu chuẩn 5: Đánh giá kết quả học tập của người học', 'Standard 5: Student Assessment'),
(6, 1, 'MOET-TC6', 6, 'Tiêu chuẩn 6: Đội ngũ giảng viên, nghiên cứu viên', 'Standard 6: Academic Staff'),
(7, 1, 'MOET-TC7', 7, 'Tiêu chuẩn 7: Đội ngũ nhân viên và người học', 'Standard 7: Support Staff and Students'),
(8, 1, 'MOET-TC8', 8, 'Tiêu chuẩn 8: Cơ sở vật chất, trang thiết bị và kết quả đầu ra', 'Standard 8: Facilities and Output Results'),
(9, 2, 'AUN-STD1', 1, 'Standard 1: Expected Learning Outcomes (5 Criteria)', 'Standard 1: Expected Learning Outcomes'),
(10, 2, 'AUN-STD2', 2, 'Standard 2: Programme Structure and Content (7 Criteria)', 'Standard 2: Programme Structure and Content'),
(11, 2, 'AUN-STD3', 3, 'Standard 3: Teaching and Learning Approach (6 Criteria)', 'Standard 3: Teaching and Learning Approach'),
(12, 2, 'AUN-STD4', 4, 'Standard 4: Student Assessment (7 Criteria)', 'Standard 4: Student Assessment'),
(13, 2, 'AUN-STD5', 5, 'Standard 5: Academic Staff (8 Criteria)', 'Standard 5: Academic Staff'),
(14, 2, 'AUN-STD6', 6, 'Standard 6: Student Support Services (6 Criteria)', 'Standard 6: Student Support Services'),
(15, 2, 'AUN-STD7', 7, 'Standard 7: Facilities and Infrastructure (9 Criteria)', 'Standard 7: Facilities and Infrastructure'),
(16, 2, 'AUN-STD8', 8, 'Standard 8: Output and Outcomes (5 Criteria)', 'Standard 8: Output and Outcomes');

-- 8. Tiêu chí tiêu biểu (Bao gồm các tiêu chí điều kiện bắt buộc đạt của TT 04/2025)
INSERT INTO criterion (id, standard_id, version_id, code, name, is_mandatory, suggested_box_code) VALUES
(1, 1, 1, 'TC1.1', 'Mục tiêu và chuẩn đầu ra của CTĐT được xây dựng rõ ràng, nhất quán với sứ mạng, tầm nhìn (Tiêu chí điều kiện)', TRUE, 'H01'),
(2, 1, 1, 'TC1.2', 'Chuẩn đầu ra của CTĐT bao gồm chuẩn đầu ra chung và chuẩn đầu ra chuyên môn', FALSE, 'H01'),
(3, 2, 1, 'TC2.1', 'Bản mô tả CTĐT đầy đủ thông tin, cập nhật và được công bố công khai cho các bên liên quan (Tiêu chí điều kiện)', TRUE, 'H02'),
(4, 3, 1, 'TC3.2', 'Đề cương chi tiết các học phần thể hiện rõ đóng góp vào chuẩn đầu ra CTĐT (Tiêu chí điều kiện)', TRUE, 'H03'),
(5, 5, 1, 'TC5.1', 'Quy định và phương pháp đánh giá kết quả học tập đo lường mức độ đạt chuẩn đầu ra (Tiêu chí điều kiện)', TRUE, 'H05'),
(6, 6, 1, 'TC6.1', 'Đội ngũ giảng viên đảm bảo đủ về số lượng và trình độ chuẩn theo quy định (Tiêu chí điều kiện)', TRUE, 'H06'),
(7, 7, 1, 'TC7.2', 'Hoạt động tư vấn học tập, hỗ trợ việc làm và rèn luyện kỹ năng cho người học', FALSE, 'H07'),
(8, 8, 1, 'TC8.1', 'Hệ thống phòng thí nghiệm, thực hành CNTT và thư viện số đáp ứng yêu cầu đào tạo (Tiêu chí điều kiện)', TRUE, 'H08'),
(9, 9, 2, 'AUN1.1', 'The programme to show that the expected learning outcomes are appropriately formulated in accordance with vision and mission', TRUE, 'H01'),
(10, 9, 2, 'AUN1.2', 'The programme to show that the expected learning outcomes cover both generic and subject-specific outcomes', FALSE, 'H01'),
(11, 10, 2, 'AUN2.1', 'The specifications of the programme and its courses are comprehensive, up-to-date, and made available', TRUE, 'H02'),
(12, 12, 2, 'AUN4.1', 'A variety of assessment methods are used and constructively aligned to achieving the expected learning outcomes', TRUE, 'H05');

-- 9. Đối sánh tiêu chí (criterion_crosswalk)
INSERT INTO criterion_crosswalk (id, source_criterion_id, target_criterion_id, mapping_strength, note) VALUES
(1, 1, 9, 'EQUIVALENT', 'TC 1.1 (TT 04/2025) tương đương hoàn toàn với AUN-QA Criterion 1.1 về xây dựng Chuẩn đầu ra'),
(2, 2, 10, 'EQUIVALENT', 'TC 1.2 (TT 04/2025) tương đương với AUN-QA Criterion 1.2 về kỹ năng chung và chuyên môn'),
(3, 3, 11, 'EQUIVALENT', 'TC 2.1 (TT 04/2025) tương đương với AUN-QA Criterion 2.1 về Bản mô tả CTĐT và Đề cương học phần'),
(4, 5, 12, 'EQUIVALENT', 'TC 5.1 (TT 04/2025) tương đương với AUN-QA Criterion 4.1 về đánh giá người học bám sát CĐR');

-- 10. Vị trí kho vật lý 4 cấp (storage_location) & 8 Hộp minh chứng (box)
INSERT INTO storage_location (id, parent_id, code, name, level_type, max_boxes) VALUES
(1, NULL, 'PHONG_A2.105', 'Phòng Lưu trữ ĐBCL A2.105', 'ROOM', 100),
(2, 1, 'PHONG_A2.105_TU_A', 'Phòng A2.105 - Dãy tủ A (Bộ GD&ĐT)', 'CABINET', 50),
(3, 2, 'PHONG_A2.105_TU_A_KE_1', 'Phòng A2.105 - Dãy tủ A - Kệ 1', 'SHELF', 20),
(4, 3, 'PHONG_A2.105_TU_A_KE_1_NGAN_1', 'Phòng A2.105 - Dãy tủ A - Kệ 1 - Ngăn 1', 'COMPARTMENT', 10),
(5, NULL, 'PHONG_B1.02', 'Phòng Họp Đoàn Đánh giá ngoài B1.02', 'ROOM', 100),
(6, 5, 'PHONG_B1.02_TU_B', 'Phòng B1.02 - Dãy tủ B (Hồ sơ Thẩm định)', 'CABINET', 50),
(7, 6, 'PHONG_B1.02_TU_B_KE_2', 'Phòng B1.02 - Dãy tủ B - Kệ 2', 'SHELF', 20),
(8, 7, 'PHONG_B1.02_TU_B_KE_2_NGAN_2', 'Phòng B1.02 - Dãy tủ B - Kệ 2 - Ngăn 2', 'COMPARTMENT', 10);

INSERT INTO box (id, box_code, name, standard_set_id, location_id, qr_code_payload, capacity, status, created_by) VALUES
(1, 'H01', 'Hộp 01 - Tiêu chuẩn 1: Mục tiêu và Chuẩn đầu ra CTĐT', 1, 4, 'QEMS://BOX/H01?loc=A2.105-A-K1-N1', 30, 'ACTIVE', 4),
(2, 'H02', 'Hộp 02 - Tiêu chuẩn 2: Bản mô tả Chương trình đào tạo', 1, 4, 'QEMS://BOX/H02?loc=A2.105-A-K1-N1', 30, 'ACTIVE', 4),
(3, 'H03', 'Hộp 03 - Tiêu chuẩn 3: Cấu trúc và Nội dung dạy học', 1, 4, 'QEMS://BOX/H03?loc=A2.105-A-K1-N1', 30, 'ACTIVE', 4),
(4, 'H04', 'Hộp 04 - Tiêu chuẩn 4: Phương pháp tiếp cận Dạy và Học', 1, 4, 'QEMS://BOX/H04?loc=A2.105-A-K1-N1', 30, 'ACTIVE', 4),
(5, 'H05', 'Hộp 05 - Tiêu chuẩn 5: Đánh giá kết quả học tập người học', 1, 8, 'QEMS://BOX/H05?loc=B1.02-B-K2-N2', 30, 'ACTIVE', 4),
(6, 'H06', 'Hộp 06 - Tiêu chuẩn 6: Đội ngũ giảng viên, nghiên cứu viên', 1, 8, 'QEMS://BOX/H06?loc=B1.02-B-K2-N2', 30, 'ACTIVE', 4),
(7, 'H07', 'Hộp 07 - Tiêu chuẩn 7: Đội ngũ nhân viên và Người học', 1, 8, 'QEMS://BOX/H07?loc=B1.02-B-K2-N2', 30, 'ACTIVE', 4),
(8, 'H08', 'Hộp 08 - Tiêu chuẩn 8: Cơ sở vật chất và Kết quả đầu ra', 1, 8, 'QEMS://BOX/H08?loc=B1.02-B-K2-N2', 30, 'ACTIVE', 4);

-- 11. Hồ sơ Minh chứng thực tế (evidence) trích xuất từ 2 file Word Danh mục Bộ GD&ĐT và AUN-QA
INSERT INTO evidence (id, evidence_code, title, title_en, document_number, issue_date, issuing_authority, owner_unit_id, program_id, overall_status, has_personal_data, created_by) VALUES
(1, 'H1.01.01.01', 'Quyết định về việc ban hành Mục tiêu và Chuẩn đầu ra CTĐT trình độ đại học ngành Công nghệ thông tin', 'Decision on Promulgating Objectives and Expected Learning Outcomes for Bachelor of IT Programme', '412/QĐ-ĐHTNMT', '2024-08-15', 'Hiệu trưởng Trường ĐH Tài nguyên và Môi trường TP.HCM', 2, 1, 'APPROVED', FALSE, 3),
(2, 'H1.01.01.02', 'Biên bản họp Hội đồng Khoa học và Đào tạo thông qua Chuẩn đầu ra CTĐT ngành CNTT giai đoạn 2022-2027', 'Minutes of Science and Training Council Meeting on Approving IT Programme ELOs (2022-2027)', '18/BB-HĐKHĐT', '2024-07-20', 'Hội đồng Khoa học và Đào tạo', 2, 1, 'APPROVED', FALSE, 3),
(3, 'H1.01.01.03', 'Báo cáo tổng hợp kết quả khảo sát ý kiến doanh nghiệp và cựu sinh viên về Chuẩn đầu ra ngành CNTT', 'Synthesis Report on Employer and Alumni Survey Regarding IT Expected Learning Outcomes', '85/BC-KCNTT', '2024-06-10', 'Khoa Công nghệ thông tin', 2, 1, 'APPROVED', FALSE, 3),
(4, 'H2.02.01.01', 'Quyết định ban hành Bản mô tả Chương trình đào tạo và Khung chương trình ngành Công nghệ thông tin (150 tín chỉ)', 'Decision on Promulgating Programme Specification and Curriculum Framework for IT (150 Credits)', '508/QĐ-ĐHTNMT', '2024-09-05', 'Hiệu trưởng Trường ĐH Tài nguyên và Môi trường TP.HCM', 2, 1, 'APPROVED', FALSE, 3),
(5, 'H3.03.02.01', 'Bộ Đề cương chi tiết 62 học phần ngành Công nghệ thông tin tích hợp Ma trận đóng góp Chuẩn đầu ra (CLO-PLO)', 'Complete Set of 62 Course Syllabi for IT Integrated with CLO-PLO Contribution Matrix', '112/ĐCHP-CNTT', '2024-09-12', 'Khoa Công nghệ thông tin', 2, 1, 'APPROVED', FALSE, 3),
(6, 'H5.05.01.01', 'Quy chế đào tạo trình độ đại học và Quy định tổ chức thi, kiểm tra đánh giá theo Chuẩn đầu ra (Rubrics)', 'Academic Regulations and Guidelines on Outcome-Based Student Assessment and Rubrics', '789/QĐ-ĐHTNMT', '2024-10-01', 'Phòng Đào tạo & Phòng KT&ĐBCL', 4, 1, 'APPROVED', FALSE, 3),
(7, 'H6.06.01.01', 'Danh sách cơ hữu và Hồ sơ năng lực đội ngũ Giảng viên Khoa Công nghệ thông tin năm học 2025-2026', 'Roster and Competency Profiles of Full-time Faculty Members in Faculty of IT (AY 2025-2026)', '204/DS-TCCB', '2025-10-15', 'Phòng Tổ chức Hành chính', 2, 1, 'APPROVED', TRUE, 3),
(8, 'H8.08.01.01', 'Báo cáo kiểm kê hệ thống Phòng máy thực hành, Server AI/Cloud và Thư viện số phục vụ ngành CNTT', 'Inventory Report on Computer Labs, AI/Cloud Servers, and Digital Library for IT Programme', '310/BC-TTTV', '2025-11-20', 'Trung tâm Thông tin - Thư viện', 5, 1, 'APPROVED', FALSE, 3),
(9, 'H7.07.02.01', 'Báo cáo hoạt động Cố vấn học tập và Hỗ trợ sinh viên nghiên cứu khoa học, khởi nghiệp năm 2025', 'Report on Academic Advising and Student Research/Startup Support Activities in 2025', '145/BC-CTSV', '2025-12-05', 'Phòng Công tác Sinh viên', 2, 1, 'PENDING', FALSE, 3),
(10, 'H8.08.05.01', 'Bảng tổng hợp tỷ lệ sinh viên ngành CNTT tốt nghiệp và có việc làm đúng chuyên ngành trong 12 tháng (Đã chuẩn hóa mã)', 'Summary Table of IT Graduation Rate and Employment Rate Within 12 Months After Graduation', '92/TK-KTĐBCL', '2026-01-18', 'Phòng Khảo thí và Đảm bảo chất lượng', 3, 1, 'DRAFT', FALSE, 3);

-- 12. Tập tin lưu trữ & Phiên bản minh chứng (stored_file, evidence_version, evidence_current_version)
INSERT INTO stored_file (id, original_name, storage_path, mime_type, file_size_bytes, sha256_hash, uploaded_by) VALUES
(1, 'H1.01.01.01_QD_ChuanDauRa_CNTT_v1.pdf', '/storage/2026/H1.01.01.01_v1.pdf', 'application/pdf', 1420500, 'a1b2c3d4e5f60718293a4b5c6d7e8f90a1b2c3d4e5f60718293a4b5c6d7e8f90', 3),
(2, 'H1.01.01.01_QD_ChuanDauRa_CNTT_v2_TT04_2025.pdf', '/storage/2026/H1.01.01.01_v2.pdf', 'application/pdf', 1685400, 'f9e8d7c6b5a493827106f5e4d3c2b1a0f9e8d7c6b5a493827106f5e4d3c2b1a0', 3);

INSERT INTO evidence_version (id, evidence_id, version_no, language_code, pdf_file_id, status, changelog, created_by, approved_by) VALUES
(1, 1, 1, 'vi', 1, 'APPROVED', 'Phiên bản v1: Quyết định ban hành Chuẩn đầu ra năm 2024', 3, 5),
(2, 1, 2, 'vi', 2, 'APPROVED', 'Phiên bản v2: Cập nhật đối sánh theo Thông tư 04/2025/TT-BGDĐT (Giữ nguyên lịch sử bản v1)', 3, 5);

INSERT INTO evidence_current_version (evidence_id, language_code, version_id) VALUES
(1, 'vi', 1);

-- 13. Liên kết 1 Minh chứng gốc cho nhiều Tiêu chí của cả Bộ GD&ĐT và AUN-QA (evidence_link)
INSERT INTO evidence_link (id, evidence_id, program_id, criterion_id, relevance_type, usage_note, linked_by) VALUES
(1, 1, 1, 1, 'CORE', 'Minh chứng cốt lõi cho Tiêu chí điều kiện 1.1 của Bộ GD&ĐT (TT 04/2025)', 3),
(2, 1, 1, 2, 'SUPPORTING', 'Minh chứng bổ trợ cho Tiêu chí 1.2 của Bộ GD&ĐT', 3),
(3, 1, 1, 9, 'CORE', 'Dùng chung trực tiếp cho AUN-QA v4.0 Criterion 1.1 (Expected Learning Outcomes)', 3),
(4, 1, 1, 10, 'SUPPORTING', 'Dùng chung cho AUN-QA v4.0 Criterion 1.2', 3),
(5, 4, 1, 3, 'CORE', 'Minh chứng cốt lõi cho Tiêu chí điều kiện 2.1 của Bộ GD&ĐT', 3),
(6, 4, 1, 11, 'CORE', 'Dùng chung cho AUN-QA v4.0 Criterion 2.1 (Programme Specification)', 3),
(7, 6, 1, 5, 'CORE', 'Minh chứng cốt lõi cho Tiêu chí điều kiện 5.1 của Bộ GD&ĐT', 3),
(8, 6, 1, 12, 'CORE', 'Dùng chung cho AUN-QA v4.0 Criterion 4.1 (Student Assessment)', 3);

-- 14. Xếp hộp minh chứng (evidence_placement)
INSERT INTO evidence_placement (id, evidence_id, box_id, box_type, folder_slot_no, placed_by) VALUES
(1, 1, 1, 'BOTH', 1, 4),
(2, 2, 1, 'BOTH', 2, 4),
(3, 3, 1, 'BOTH', 3, 4),
(4, 4, 2, 'BOTH', 1, 4),
(5, 5, 3, 'BOTH', 1, 4),
(6, 6, 5, 'BOTH', 1, 4),
(7, 7, 6, 'BOTH', 1, 4),
(8, 8, 8, 'BOTH', 1, 4);

-- 15. Cổng Đoàn kiểm định (accreditation_session, session_member, session_evidence, assessor_note)
INSERT INTO accreditation_session (id, code, name, program_id, start_at, end_at, status, allow_download, watermark_template, created_by) VALUES
(1, 'DGN-CNTT-2026', 'Đợt Đánh giá ngoài CTĐT ngành Công nghệ thông tin năm 2026 (MOET TT04/2025 & AUN-QA 4.0)', 1, '2026-01-01 00:00:00+07', '2026-12-31 23:59:59+07', 'OPEN', FALSE, 'CONFIDENTIAL - {FULL_NAME} - {EMAIL} - {TIMESTAMP}', 1);

INSERT INTO session_member (id, session_id, user_id, assessor_role, access_start_at, access_end_at, is_locked, invited_by) VALUES
(1, 1, 6, 'CHAIR', '2026-01-01 00:00:00+07', '2026-12-31 23:59:59+07', FALSE, 1),
(2, 1, 7, 'MEMBER', '2025-01-01 00:00:00+07', '2025-12-31 23:59:59+07', TRUE, 1);

INSERT INTO session_standard_version (session_id, version_id) VALUES (1, 1), (1, 2);

INSERT INTO session_evidence (id, session_id, evidence_id, published_by) VALUES
(1, 1, 1, 2), (2, 1, 2, 2), (3, 1, 3, 2), (4, 1, 4, 2), (5, 1, 5, 2), (6, 1, 6, 2), (7, 1, 7, 2), (8, 1, 8, 2);

INSERT INTO assessor_note (id, session_id, user_id, criterion_id, evidence_id, quick_rating, note_content, is_private) VALUES
(1, 1, 6, 1, 1, 5, 'Minh chứng H1.01.01.01 thể hiện rõ sự tham gia của doanh nghiệp CNTT khi rà soát Chuẩn đầu ra. Cần kiểm tra thêm bản v2 tại phòng họp B1.02.', TRUE);

COMMIT;