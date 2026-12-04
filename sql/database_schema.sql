-- =============================================================================
-- QUALITY EVIDENCE MANAGEMENT SYSTEM (QEMS) - UNIFIED POSTGRESQL 15+ SCHEMA
-- Đơn vị: Trường Đại học Tài nguyên và Môi trường TP.HCM (HCMUNRE) - Khoa CNTT
-- Học phần: Thực tập ngành (MĐ24) - Lớp 08CH_CNTT01
-- Giảng viên hướng dẫn / Super Admin: TS. Dương Thị Thúy Nga
-- Thực hiện rà soát, chuẩn hóa & tích hợp: NHÓM 8 (Dũng, Nam, Sơn)
-- Tổng số bảng: 47 bảng (46 bảng chuẩn của Nhóm 2 + 1 bảng assessor_note của Nhóm 8)
-- =============================================================================

BEGIN;

CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS unaccent;

-- -----------------------------------------------------------------------------
-- Bảng: org_unit | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Đơn vị tổ chức (Trường, Khoa, Phòng ban, Trung tâm) (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS org_unit (
    id SERIAL PRIMARY KEY,
    code VARCHAR(30) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    unit_type VARCHAR(20) NOT NULL CHECK (unit_type IN ('UNIVERSITY','FACULTY','DEPARTMENT','CENTER')),
    parent_id INTEGER REFERENCES org_unit(id) ON DELETE SET NULL,
    is_active BOOLEAN NOT NULL,
    created_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_org_unit_code ON org_unit (code);
CREATE INDEX IF NOT EXISTS idx_org_unit_name ON org_unit (name);
CREATE INDEX IF NOT EXISTS idx_org_unit_parent ON org_unit (parent_id);

-- -----------------------------------------------------------------------------
-- Bảng: training_program | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Chương trình đào tạo thực hiện kiểm định (CNTT, HTTT...) (Nhóm 1 & Nhóm 2)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS training_program (
    id SERIAL PRIMARY KEY,
    code VARCHAR(30) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    name_en VARCHAR(200),
    degree_level VARCHAR(30) NOT NULL CHECK (degree_level IN ('BACHELOR','MASTER','DOCTOR')),
    org_unit_id INTEGER NOT NULL REFERENCES org_unit(id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_program_code ON training_program (code);
CREATE INDEX IF NOT EXISTS idx_program_org ON training_program (org_unit_id);

-- -----------------------------------------------------------------------------
-- Bảng: app_user | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Tài khoản người dùng toàn hệ thống (Super Admin, QA, GV, Đoàn ĐGN) (Nhóm 2, 6 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS app_user (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    org_unit_id INTEGER REFERENCES org_unit(id) ON DELETE SET NULL,
    account_type VARCHAR(20) NOT NULL CHECK (account_type IN ('INTERNAL','EXTERNAL_ASSESSOR')),
    is_superuser BOOLEAN NOT NULL,
    is_active BOOLEAN NOT NULL,
    valid_from TIMESTAMPTZ,
    valid_until TIMESTAMPTZ CHECK (valid_until IS NULL OR valid_until > valid_from),
    failed_login_count SMALLINT NOT NULL CHECK (failed_login_count >= 0),
    locked_until TIMESTAMPTZ,
    created_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_username ON app_user (username);
CREATE INDEX IF NOT EXISTS idx_user_email ON app_user (email);
CREATE INDEX IF NOT EXISTS idx_user_org ON app_user (org_unit_id);
CREATE INDEX IF NOT EXISTS idx_user_type ON app_user (account_type);
CREATE INDEX IF NOT EXISTS idx_user_validity ON app_user (valid_until);

-- -----------------------------------------------------------------------------
-- Bảng: role | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Danh mục vai trò hệ thống (RBAC) (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS role (
    id SERIAL PRIMARY KEY,
    code VARCHAR(40) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    can_download_pdf BOOLEAN NOT NULL,
    require_watermark BOOLEAN NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_role_code ON role (code);

-- -----------------------------------------------------------------------------
-- Bảng: permission | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Danh mục quyền thao tác chi tiết theo phân hệ (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS permission (
    id SERIAL PRIMARY KEY,
    code VARCHAR(60) UNIQUE NOT NULL,
    module VARCHAR(30) NOT NULL,
    name VARCHAR(150) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_perm_code ON permission (code);
CREATE INDEX IF NOT EXISTS idx_perm_module ON permission (module);

-- -----------------------------------------------------------------------------
-- Bảng: role_permission | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Bảng trung gian gán quyền cho vai trò (N-N) (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS role_permission (
    role_id INTEGER REFERENCES role(id) ON DELETE RESTRICT,
    permission_id INTEGER NOT NULL REFERENCES permission(id) ON DELETE CASCADE,
    granted_at TIMESTAMPTZ NOT NULL,
    PRIMARY KEY (role_id, permission_id)
);

CREATE INDEX IF NOT EXISTS idx_rp_role ON role_permission (role_id);
CREATE INDEX IF NOT EXISTS idx_rp_perm ON role_permission (permission_id);

-- -----------------------------------------------------------------------------
-- Bảng: user_role | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Gán vai trò cho người dùng kèm phạm vi dữ liệu (Đơn vị, CTĐT) (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS user_role (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_user(id) ON DELETE CASCADE,
    role_id INTEGER NOT NULL REFERENCES role(id) ON DELETE RESTRICT,
    scope_org_unit_id INTEGER REFERENCES org_unit(id) ON DELETE SET NULL,
    scope_program_id INTEGER REFERENCES training_program(id) ON DELETE SET NULL,
    granted_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    valid_until TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_ur_user ON user_role (user_id);
CREATE INDEX IF NOT EXISTS idx_ur_role ON user_role (role_id);
CREATE INDEX IF NOT EXISTS idx_ur_org ON user_role (scope_org_unit_id);
CREATE INDEX IF NOT EXISTS idx_ur_prog ON user_role (scope_program_id);

-- -----------------------------------------------------------------------------
-- Bảng: work_group | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Nhóm công tác chuyên trách (Nhóm 1 -> Nhóm 9, Tổ Tiêu chuẩn) (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS work_group (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    is_active BOOLEAN NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_wg_code ON work_group (code);

-- -----------------------------------------------------------------------------
-- Bảng: work_group_role | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Gán vai trò mặc định cho nhóm công tác (bảng bị sót số đếm ở Slide 7 Nhóm 2) (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS work_group_role (
    group_id INTEGER REFERENCES work_group(id) ON DELETE RESTRICT,
    role_id INTEGER NOT NULL REFERENCES role(id) ON DELETE CASCADE,
    PRIMARY KEY (group_id, role_id)
);

CREATE INDEX IF NOT EXISTS idx_wgr_group ON work_group_role (group_id);
CREATE INDEX IF NOT EXISTS idx_wgr_role ON work_group_role (role_id);

-- -----------------------------------------------------------------------------
-- Bảng: work_group_member | Cụm: 4.1. Tổ chức & Phân quyền
-- Mô tả: Danh sách thành viên thuộc nhóm công tác (Nhóm 2 & Nhóm 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS work_group_member (
    group_id INTEGER REFERENCES work_group(id) ON DELETE RESTRICT,
    user_id INTEGER NOT NULL REFERENCES app_user(id) ON DELETE CASCADE,
    is_leader BOOLEAN NOT NULL,
    joined_at TIMESTAMPTZ NOT NULL,
    PRIMARY KEY (group_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_wgm_group ON work_group_member (group_id);
CREATE INDEX IF NOT EXISTS idx_wgm_user ON work_group_member (user_id);

-- -----------------------------------------------------------------------------
-- Bảng: standard_set | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Danh mục Bộ tiêu chuẩn kiểm định (MOET, AUN-QA) (Nhóm 1 & Nhóm 2)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS standard_set (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    issuing_agency VARCHAR(150)
);

CREATE INDEX IF NOT EXISTS idx_stdset_code ON standard_set (code);

-- -----------------------------------------------------------------------------
-- Bảng: standard_set_version | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Phiên bản Bộ tiêu chuẩn (TT 04/2025/TT-BGDĐT, AUN-QA v4.0) (Nhóm 1 & Nhóm 2)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS standard_set_version (
    id SERIAL PRIMARY KEY,
    set_id INTEGER NOT NULL REFERENCES standard_set(id) ON DELETE CASCADE,
    version_code VARCHAR(30) NOT NULL,
    effective_date DATE,
    status VARCHAR(15) NOT NULL CHECK (status IN ('DRAFT','ACTIVE','ARCHIVED'))
);

CREATE INDEX IF NOT EXISTS idx_stdver_set ON standard_set_version (set_id);
CREATE INDEX IF NOT EXISTS idx_stdver_code ON standard_set_version (version_code);

-- -----------------------------------------------------------------------------
-- Bảng: standard | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Danh mục Tiêu chuẩn (8 Tiêu chuẩn Bộ GD&ĐT, 8 Tiêu chuẩn AUN-QA) (Nhóm 1 & Nhóm 2)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS standard (
    id SERIAL PRIMARY KEY,
    version_id INTEGER NOT NULL REFERENCES standard_set_version(id) ON DELETE CASCADE,
    code VARCHAR(20) NOT NULL,
    order_no SMALLINT NOT NULL CHECK (order_no > 0),
    name VARCHAR(300) NOT NULL,
    name_en VARCHAR(300)
);

CREATE INDEX IF NOT EXISTS idx_std_ver ON standard (version_id);
CREATE INDEX IF NOT EXISTS idx_std_code ON standard (code);

-- -----------------------------------------------------------------------------
-- Bảng: criterion | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Danh mục Tiêu chí (52 tiêu chí MOET - 10 tiêu chí điều kiện; 53 yêu cầu AUN-QA) (Nhóm 1 & Nhóm 2)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS criterion (
    id SERIAL PRIMARY KEY,
    standard_id INTEGER NOT NULL REFERENCES standard(id) ON DELETE CASCADE,
    version_id INTEGER NOT NULL REFERENCES standard_set_version(id) ON DELETE CASCADE,
    code VARCHAR(20) NOT NULL,
    name VARCHAR(500) NOT NULL,
    is_mandatory BOOLEAN NOT NULL,
    suggested_box_code VARCHAR(20)
);

CREATE INDEX IF NOT EXISTS idx_crit_std ON criterion (standard_id);
CREATE INDEX IF NOT EXISTS idx_crit_ver ON criterion (version_id);
CREATE INDEX IF NOT EXISTS idx_crit_code ON criterion (code);
CREATE INDEX IF NOT EXISTS idx_crit_mandatory ON criterion (is_mandatory);

-- -----------------------------------------------------------------------------
-- Bảng: criterion_crosswalk | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Bảng ánh xạ tương đương giữa tiêu chí Bộ GD&ĐT và yêu cầu AUN-QA (Nhóm 1, 2, 5 & 7)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS criterion_crosswalk (
    id SERIAL PRIMARY KEY,
    source_criterion_id INTEGER NOT NULL REFERENCES criterion(id) ON DELETE CASCADE,
    target_criterion_id INTEGER NOT NULL REFERENCES criterion(id) ON DELETE CASCADE,
    mapping_strength VARCHAR(20) NOT NULL CHECK (mapping_strength IN ('EQUIVALENT','PARTIAL','RELATED')),
    note TEXT
);

CREATE INDEX IF NOT EXISTS idx_cw_source ON criterion_crosswalk (source_criterion_id);
CREATE INDEX IF NOT EXISTS idx_cw_target ON criterion_crosswalk (target_criterion_id);

-- -----------------------------------------------------------------------------
-- Bảng: criterion_compliance | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Trạng thái đáp ứng và điểm tự đánh giá của từng Tiêu chí theo CTĐT (Nhóm 1, 2 & 7)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS criterion_compliance (
    id SERIAL PRIMARY KEY,
    criterion_id INTEGER NOT NULL REFERENCES criterion(id) ON DELETE CASCADE,
    program_id INTEGER NOT NULL REFERENCES training_program(id) ON DELETE CASCADE,
    status VARCHAR(15) NOT NULL CHECK (status IN ('MET','PARTIAL','NOT_MET','PENDING')),
    self_score SMALLINT CHECK (self_score BETWEEN 1 AND 7),
    assessed_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    updated_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_comp_crit ON criterion_compliance (criterion_id);
CREATE INDEX IF NOT EXISTS idx_comp_prog ON criterion_compliance (program_id);
CREATE INDEX IF NOT EXISTS idx_comp_status ON criterion_compliance (status);

-- -----------------------------------------------------------------------------
-- Bảng: evidence_requirement | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Danh mục minh chứng cần có / gợi ý theo từng tiêu chí (159 gợi ý AUN-QA & danh mục MOET) (Nhóm 1, 2 & 5)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence_requirement (
    id SERIAL PRIMARY KEY,
    version_id INTEGER NOT NULL REFERENCES standard_set_version(id) ON DELETE CASCADE,
    criterion_id INTEGER NOT NULL REFERENCES criterion(id) ON DELETE CASCADE,
    code VARCHAR(40) NOT NULL,
    name VARCHAR(1000) NOT NULL,
    responsible_unit_id INTEGER REFERENCES org_unit(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_req_ver ON evidence_requirement (version_id);
CREATE INDEX IF NOT EXISTS idx_req_crit ON evidence_requirement (criterion_id);
CREATE INDEX IF NOT EXISTS idx_req_code ON evidence_requirement (code);

-- -----------------------------------------------------------------------------
-- Bảng: requirement_review | Cụm: 4.2. Bộ tiêu chuẩn & Yêu cầu
-- Mô tả: Đánh giá mức độ đáp ứng của từng yêu cầu minh chứng theo CTĐT (Nhóm 1 & Nhóm 2)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS requirement_review (
    requirement_id INTEGER REFERENCES evidence_requirement(id) ON DELETE RESTRICT,
    program_id INTEGER NOT NULL REFERENCES training_program(id) ON DELETE CASCADE,
    fulfillment_status VARCHAR(20) NOT NULL CHECK (fulfillment_status IN ('ENOUGH','PARTIAL','MISSING')),
    reviewed_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    PRIMARY KEY (requirement_id, program_id)
);

CREATE INDEX IF NOT EXISTS idx_rr_req ON requirement_review (requirement_id);
CREATE INDEX IF NOT EXISTS idx_rr_prog ON requirement_review (program_id);

-- -----------------------------------------------------------------------------
-- Bảng: evidence | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Hồ sơ minh chứng gốc (1 mã định danh duy nhất dùng chung nhiều tiêu chí) (Nhóm 2, 3, 5 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence (
    id SERIAL PRIMARY KEY,
    evidence_code VARCHAR(30) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    title_en VARCHAR(500),
    document_number VARCHAR(100),
    issue_date DATE,
    issuing_authority VARCHAR(200),
    owner_unit_id INTEGER NOT NULL REFERENCES org_unit(id) ON DELETE RESTRICT,
    program_id INTEGER NOT NULL REFERENCES training_program(id) ON DELETE RESTRICT,
    overall_status VARCHAR(20) NOT NULL CHECK (overall_status IN ('DRAFT','PENDING','APPROVED','RETURNED')),
    has_personal_data BOOLEAN NOT NULL,
    is_deleted BOOLEAN NOT NULL,
    created_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_ev_code ON evidence (evidence_code);
CREATE INDEX IF NOT EXISTS idx_ev_title_gin ON evidence USING gin (title gin_trgm_ops);
CREATE INDEX IF NOT EXISTS idx_ev_docnum ON evidence (document_number);
CREATE INDEX IF NOT EXISTS idx_ev_issuedate ON evidence (issue_date);
CREATE INDEX IF NOT EXISTS idx_ev_unit ON evidence (owner_unit_id);
CREATE INDEX IF NOT EXISTS idx_ev_prog ON evidence (program_id);
CREATE INDEX IF NOT EXISTS idx_ev_status ON evidence (overall_status);

-- -----------------------------------------------------------------------------
-- Bảng: stored_file | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Kho lưu trữ tập tin vật lý trên máy chủ (DOCX, PDF, SHA-256) (Nhóm 2 & Nhóm 3)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS stored_file (
    id SERIAL PRIMARY KEY,
    original_name VARCHAR(255) NOT NULL,
    storage_path VARCHAR(500) UNIQUE NOT NULL,
    mime_type VARCHAR(100) NOT NULL,
    file_size_bytes BIGINT NOT NULL CHECK (file_size_bytes >= 0),
    sha256_hash CHAR(64) NOT NULL,
    uploaded_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    uploaded_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_file_sha256 ON stored_file (sha256_hash);

-- -----------------------------------------------------------------------------
-- Bảng: evidence_version | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Lịch sử phiên bản tập tin minh chứng (v1, v2... bất biến sau khi Approved) (Nhóm 2, 3 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence_version (
    id SERIAL PRIMARY KEY,
    evidence_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    version_no SMALLINT NOT NULL CHECK (version_no >= 1),
    language_code CHAR(2) NOT NULL CHECK (language_code IN ('vi','en')),
    template_id INTEGER REFERENCES document_template(id) ON DELETE SET NULL,
    docx_file_id INTEGER REFERENCES stored_file(id) ON DELETE SET NULL,
    pdf_file_id INTEGER REFERENCES stored_file(id) ON DELETE SET NULL,
    status VARCHAR(15) NOT NULL CHECK (status IN ('DRAFT','PENDING','APPROVED','RETURNED','SUPERSEDED')),
    changelog TEXT,
    translated_from_version_id INTEGER REFERENCES evidence_version(id) ON DELETE SET NULL,
    created_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    approved_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL,
    approved_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_evver_ev ON evidence_version (evidence_id);
CREATE INDEX IF NOT EXISTS idx_evver_no ON evidence_version (version_no);
CREATE INDEX IF NOT EXISTS idx_evver_status ON evidence_version (status);

-- -----------------------------------------------------------------------------
-- Bảng: evidence_current_version | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Con trỏ phiên bản hiện hành của minh chứng theo ngôn ngữ (vi/en) (Nhóm 2, 3, 7 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence_current_version (
    evidence_id INTEGER REFERENCES evidence(id) ON DELETE RESTRICT,
    language_code CHAR(2) NOT NULL CHECK (language_code IN ('vi','en')),
    version_id INTEGER NOT NULL REFERENCES evidence_version(id) ON DELETE RESTRICT,
    updated_at TIMESTAMPTZ NOT NULL,
    PRIMARY KEY (evidence_id, language_code)
);

CREATE INDEX IF NOT EXISTS idx_ecv_ev ON evidence_current_version (evidence_id);
CREATE INDEX IF NOT EXISTS idx_ecv_ver ON evidence_current_version (version_id);

-- -----------------------------------------------------------------------------
-- Bảng: evidence_link | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Liên kết N-N giữa 1 Minh chứng gốc với nhiều Tiêu chí (cả MOET và AUN-QA) (Nhóm 2, 5, 7 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence_link (
    id SERIAL PRIMARY KEY,
    evidence_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    program_id INTEGER NOT NULL REFERENCES training_program(id) ON DELETE CASCADE,
    criterion_id INTEGER NOT NULL REFERENCES criterion(id) ON DELETE CASCADE,
    requirement_id INTEGER REFERENCES evidence_requirement(id) ON DELETE SET NULL,
    relevance_type VARCHAR(20) NOT NULL CHECK (relevance_type IN ('CORE','SUPPORTING')),
    usage_note TEXT,
    linked_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    linked_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_evlink_ev ON evidence_link (evidence_id);
CREATE INDEX IF NOT EXISTS idx_evlink_prog ON evidence_link (program_id);
CREATE INDEX IF NOT EXISTS idx_evlink_crit ON evidence_link (criterion_id);
CREATE INDEX IF NOT EXISTS idx_evlink_req ON evidence_link (requirement_id);

-- -----------------------------------------------------------------------------
-- Bảng: evidence_duplicate_candidate | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Phát hiện và cảnh báo hồ sơ minh chứng nghi trùng lặp (SHA-256 / Số hiệu) (Nhóm 2 & Nhóm 5)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence_duplicate_candidate (
    id SERIAL PRIMARY KEY,
    evidence_a_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    evidence_b_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    similarity_score NUMERIC(5,2) NOT NULL CHECK (similarity_score BETWEEN 0 AND 100),
    match_reason VARCHAR(200) NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('PENDING','MERGED','FALSE_POSITIVE')),
    resolved_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_dup_a ON evidence_duplicate_candidate (evidence_a_id);
CREATE INDEX IF NOT EXISTS idx_dup_b ON evidence_duplicate_candidate (evidence_b_id);

-- -----------------------------------------------------------------------------
-- Bảng: document_template | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Biểu mẫu Word chuẩn phục vụ tạo lập văn bản minh chứng trực tuyến (Nhóm 2 & Nhóm 3)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS document_template (
    id SERIAL PRIMARY KEY,
    code VARCHAR(40) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    requirement_id INTEGER REFERENCES evidence_requirement(id) ON DELETE SET NULL,
    file_id INTEGER NOT NULL REFERENCES stored_file(id) ON DELETE RESTRICT,
    status VARCHAR(15) NOT NULL CHECK (status IN ('DRAFT','ACTIVE','ARCHIVED')),
    created_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    approved_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_tpl_code ON document_template (code);

-- -----------------------------------------------------------------------------
-- Bảng: doc_edit_session | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Phiên soạn thảo DOCX trực tuyến trên Web (ONLYOFFICE / Collabora) (Nhóm 2 & Nhóm 3)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS doc_edit_session (
    id SERIAL PRIMARY KEY,
    version_id INTEGER NOT NULL REFERENCES evidence_version(id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    editor_engine VARCHAR(30) NOT NULL CHECK (editor_engine IN ('ONLYOFFICE','COLLABORA')),
    status VARCHAR(15) NOT NULL CHECK (status IN ('ACTIVE','SAVED','CLOSED')),
    started_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_edit_ver ON doc_edit_session (version_id);
CREATE INDEX IF NOT EXISTS idx_edit_user ON doc_edit_session (user_id);

-- -----------------------------------------------------------------------------
-- Bảng: approval_request | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Yêu cầu gửi thẩm định – phê duyệt phiên bản minh chứng hoặc chuyển hộp (Nhóm 2, 3, 4 & 6)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS approval_request (
    id SERIAL PRIMARY KEY,
    request_type VARCHAR(25) NOT NULL CHECK (request_type IN ('EVIDENCE_VERSION','BOX_TRANSFER')),
    evidence_version_id INTEGER REFERENCES evidence_version(id) ON DELETE CASCADE,
    evidence_transfer_id INTEGER REFERENCES evidence_transfer(id) ON DELETE CASCADE,
    requested_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    status VARCHAR(15) NOT NULL CHECK (status IN ('PENDING','APPROVED','RETURNED','REJECTED')),
    reviewer_id INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    review_comment TEXT,
    requested_at TIMESTAMPTZ NOT NULL,
    reviewed_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_appr_evver ON approval_request (evidence_version_id);
CREATE INDEX IF NOT EXISTS idx_appr_transf ON approval_request (evidence_transfer_id);
CREATE INDEX IF NOT EXISTS idx_appr_status ON approval_request (status);

-- -----------------------------------------------------------------------------
-- Bảng: translation_job | Cụm: 4.3. Minh chứng & Phiên bản
-- Mô tả: Tác vụ tự động chuyển đổi ngôn ngữ Việt -> Anh cho minh chứng (Nhóm 9) (Nhóm 2 & Nhóm 9)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS translation_job (
    id SERIAL PRIMARY KEY,
    source_version_id INTEGER NOT NULL REFERENCES evidence_version(id) ON DELETE CASCADE,
    result_version_id INTEGER REFERENCES evidence_version(id) ON DELETE SET NULL,
    ai_engine VARCHAR(40) NOT NULL,
    status VARCHAR(15) NOT NULL CHECK (status IN ('QUEUED','PROCESSING','COMPLETED','FAILED')),
    requested_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    reviewed_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    completed_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_trans_src ON translation_job (source_version_id);
CREATE INDEX IF NOT EXISTS idx_trans_res ON translation_job (result_version_id);

-- -----------------------------------------------------------------------------
-- Bảng: accreditation_session | Cụm: 4.4. Cổng Đoàn Kiểm định (Nhóm 8)
-- Mô tả: Đợt/Phiên làm việc của Đoàn Đánh giá ngoài trên Cổng Kiểm định (Nhóm 8) (Nhóm 2 & Nhóm 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS accreditation_session (
    id SERIAL PRIMARY KEY,
    code VARCHAR(40) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    program_id INTEGER NOT NULL REFERENCES training_program(id) ON DELETE RESTRICT,
    start_at TIMESTAMPTZ NOT NULL,
    end_at TIMESTAMPTZ NOT NULL CHECK (end_at > start_at),
    status VARCHAR(15) NOT NULL CHECK (status IN ('DRAFT','OPEN','CLOSED','ARCHIVED')),
    allow_download BOOLEAN NOT NULL,
    watermark_template VARCHAR(200) NOT NULL,
    created_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_sess_code ON accreditation_session (code);
CREATE INDEX IF NOT EXISTS idx_sess_prog ON accreditation_session (program_id);
CREATE INDEX IF NOT EXISTS idx_sess_window ON accreditation_session (start_at);
CREATE INDEX IF NOT EXISTS idx_sess_status ON accreditation_session (status);

-- -----------------------------------------------------------------------------
-- Bảng: session_member | Cụm: 4.4. Cổng Đoàn Kiểm định (Nhóm 8)
-- Mô tả: Danh sách Chuyên gia thuộc Đoàn Đánh giá ngoài & thời hạn truy cập cổng (Nhóm 2 & Nhóm 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS session_member (
    id SERIAL PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES accreditation_session(id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES app_user(id) ON DELETE CASCADE,
    assessor_role VARCHAR(40) NOT NULL CHECK (assessor_role IN ('CHAIR','SECRETARY','LEAD_ASSESSOR','MEMBER')),
    access_start_at TIMESTAMPTZ NOT NULL,
    access_end_at TIMESTAMPTZ NOT NULL CHECK (access_end_at > access_start_at),
    is_locked BOOLEAN NOT NULL,
    invited_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    revoked_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_sm_sess ON session_member (session_id);
CREATE INDEX IF NOT EXISTS idx_sm_user ON session_member (user_id);
CREATE INDEX IF NOT EXISTS idx_sm_expiry ON session_member (access_end_at);

-- -----------------------------------------------------------------------------
-- Bảng: session_standard_version | Cụm: 4.4. Cổng Đoàn Kiểm định (Nhóm 8)
-- Mô tả: Phạm vi Bộ tiêu chuẩn được công bố trong Đợt đánh giá ngoài (Nhóm 2 & Nhóm 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS session_standard_version (
    session_id INTEGER REFERENCES accreditation_session(id) ON DELETE RESTRICT,
    version_id INTEGER NOT NULL REFERENCES standard_set_version(id) ON DELETE CASCADE,
    PRIMARY KEY (session_id, version_id)
);

CREATE INDEX IF NOT EXISTS idx_ssv_sess ON session_standard_version (session_id);
CREATE INDEX IF NOT EXISTS idx_ssv_ver ON session_standard_version (version_id);

-- -----------------------------------------------------------------------------
-- Bảng: session_evidence | Cụm: 4.4. Cổng Đoàn Kiểm định (Nhóm 8)
-- Mô tả: Danh sách Minh chứng đã phê duyệt được phép công bố ra Cổng Đoàn kiểm định (Nhóm 2 & Nhóm 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS session_evidence (
    id SERIAL PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES accreditation_session(id) ON DELETE CASCADE,
    evidence_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    published_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    published_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_se_sess ON session_evidence (session_id);
CREATE INDEX IF NOT EXISTS idx_se_ev ON session_evidence (evidence_id);

-- -----------------------------------------------------------------------------
-- Bảng: portal_access_log | Cụm: 4.4. Cổng Đoàn Kiểm định (Nhóm 8)
-- Mô tả: Nhật ký truy cập cổng & xem tài liệu PDF có watermark của Đoàn ĐGN (Nhóm 2, 3, 6 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS portal_access_log (
    id BIGSERIAL PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES accreditation_session(id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    evidence_id INTEGER REFERENCES evidence(id) ON DELETE SET NULL,
    version_id INTEGER REFERENCES evidence_version(id) ON DELETE SET NULL,
    action_type VARCHAR(40) NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    user_agent VARCHAR(300),
    watermark_rendered VARCHAR(250),
    accessed_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_pal_sess ON portal_access_log (session_id);
CREATE INDEX IF NOT EXISTS idx_pal_user ON portal_access_log (user_id);
CREATE INDEX IF NOT EXISTS idx_pal_ev ON portal_access_log (evidence_id);
CREATE INDEX IF NOT EXISTS idx_pal_ver ON portal_access_log (version_id);
CREATE INDEX IF NOT EXISTS idx_pal_action ON portal_access_log (action_type);
CREATE INDEX IF NOT EXISTS idx_pal_time ON portal_access_log (accessed_at);

-- -----------------------------------------------------------------------------
-- Bảng: assessor_note | Cụm: 4.4. Cổng Đoàn Kiểm định (Nhóm 8)
-- Mô tả: Ghi chú thẩm định cá nhân của Chuyên gia ĐGN theo Tiêu chí/Minh chứng (SRS mục 3.8) (Nhóm 8 đề xuất bổ sung)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS assessor_note (
    id SERIAL PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES accreditation_session(id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES app_user(id) ON DELETE CASCADE,
    criterion_id INTEGER REFERENCES criterion(id) ON DELETE SET NULL,
    evidence_id INTEGER REFERENCES evidence(id) ON DELETE SET NULL,
    quick_rating SMALLINT CHECK (quick_rating BETWEEN 1 AND 7),
    note_content TEXT NOT NULL,
    is_private BOOLEAN NOT NULL,
    created_at TIMESTAMPTZ NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_an_sess ON assessor_note (session_id);
CREATE INDEX IF NOT EXISTS idx_an_user ON assessor_note (user_id);
CREATE INDEX IF NOT EXISTS idx_an_crit ON assessor_note (criterion_id);
CREATE INDEX IF NOT EXISTS idx_an_ev ON assessor_note (evidence_id);

-- -----------------------------------------------------------------------------
-- Bảng: storage_location | Cụm: 4.5. Kho hộp & Luân chuyển
-- Mô tả: Cây vị trí kho vật lý 4 cấp: Phòng lưu trữ -> Dãy tủ -> Kệ -> Ngăn (Nhóm 2, 4 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS storage_location (
    id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES storage_location(id) ON DELETE RESTRICT,
    code VARCHAR(40) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    level_type VARCHAR(20) NOT NULL CHECK (level_type IN ('ROOM','CABINET','SHELF','COMPARTMENT')),
    max_boxes SMALLINT NOT NULL CHECK (max_boxes > 0)
);

CREATE INDEX IF NOT EXISTS idx_loc_parent ON storage_location (parent_id);
CREATE INDEX IF NOT EXISTS idx_loc_code ON storage_location (code);

-- -----------------------------------------------------------------------------
-- Bảng: box | Cụm: 4.5. Kho hộp & Luân chuyển
-- Mô tả: Hộp lưu trữ minh chứng (Hộp điện tử & Hộp vật lý có mã QR) (Nhóm 2, 4 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS box (
    id SERIAL PRIMARY KEY,
    box_code VARCHAR(40) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    standard_set_id INTEGER NOT NULL REFERENCES standard_set(id) ON DELETE RESTRICT,
    location_id INTEGER NOT NULL REFERENCES storage_location(id) ON DELETE RESTRICT,
    qr_code_payload VARCHAR(255) UNIQUE NOT NULL,
    capacity SMALLINT NOT NULL CHECK (capacity > 0),
    status VARCHAR(15) NOT NULL CHECK (status IN ('ACTIVE','FULL','SEALED','ARCHIVED')),
    created_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_box_code ON box (box_code);
CREATE INDEX IF NOT EXISTS idx_box_stdset ON box (standard_set_id);
CREATE INDEX IF NOT EXISTS idx_box_loc ON box (location_id);

-- -----------------------------------------------------------------------------
-- Bảng: evidence_placement | Cụm: 4.5. Kho hộp & Luân chuyển
-- Mô tả: Vị trí xếp hộp hiện tại của Hồ sơ minh chứng (1 minh chứng vật lý nằm ở 1 hộp) (Nhóm 2, 4 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence_placement (
    id SERIAL PRIMARY KEY,
    evidence_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    box_id INTEGER NOT NULL REFERENCES box(id) ON DELETE RESTRICT,
    box_type VARCHAR(15) NOT NULL CHECK (box_type IN ('PHYSICAL','DIGITAL','BOTH')),
    folder_Slot_no SMALLINT,
    placed_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    placed_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_place_ev ON evidence_placement (evidence_id);
CREATE INDEX IF NOT EXISTS idx_place_box ON evidence_placement (box_id);

-- -----------------------------------------------------------------------------
-- Bảng: evidence_transfer | Cụm: 4.5. Kho hộp & Luân chuyển
-- Mô tả: Lịch sử điều chuyển minh chứng giữa các hộp (Kịch bản nghiệm thu Bước 4) (Nhóm 2, 4 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evidence_transfer (
    id SERIAL PRIMARY KEY,
    evidence_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    box_type VARCHAR(15) NOT NULL CHECK (box_type IN ('PHYSICAL','DIGITAL','BOTH')),
    from_box_id INTEGER NOT NULL REFERENCES box(id) ON DELETE RESTRICT,
    to_box_id INTEGER NOT NULL REFERENCES box(id) ON DELETE RESTRICT,
    transfer_reason VARCHAR(300) NOT NULL,
    status VARCHAR(15) NOT NULL CHECK (status IN ('REQUESTED','APPROVED','CONFIRMED','CANCELLED')),
    requested_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    physical_confirmed_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    transferred_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_transf_ev ON evidence_transfer (evidence_id);
CREATE INDEX IF NOT EXISTS idx_transf_from ON evidence_transfer (from_box_id);
CREATE INDEX IF NOT EXISTS idx_transf_to ON evidence_transfer (to_box_id);

-- -----------------------------------------------------------------------------
-- Bảng: box_relocation | Cụm: 4.5. Kho hộp & Luân chuyển
-- Mô tả: Lịch sử di dời nguyên Hộp minh chứng sang Phòng/Tủ/Kệ/Ngăn mới (Nhóm 2 & Nhóm 4)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS box_relocation (
    id SERIAL PRIMARY KEY,
    box_id INTEGER NOT NULL REFERENCES box(id) ON DELETE CASCADE,
    from_location_id INTEGER NOT NULL REFERENCES storage_location(id) ON DELETE RESTRICT,
    to_location_id INTEGER NOT NULL REFERENCES storage_location(id) ON DELETE RESTRICT,
    moved_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    confirmed_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    moved_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_reloc_box ON box_relocation (box_id);

-- -----------------------------------------------------------------------------
-- Bảng: box_inventory | Cụm: 4.5. Kho hộp & Luân chuyển
-- Mô tả: Đợt kiểm kê kho hộp minh chứng vật lý định kỳ (Nhóm 2 & Nhóm 4)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS box_inventory (
    id SERIAL PRIMARY KEY,
    box_id INTEGER NOT NULL REFERENCES box(id) ON DELETE CASCADE,
    performed_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    inventory_date DATE NOT NULL,
    summary_note VARCHAR(300)
);

CREATE INDEX IF NOT EXISTS idx_inv_box ON box_inventory (box_id);

-- -----------------------------------------------------------------------------
-- Bảng: box_inventory_item | Cụm: 4.5. Kho hộp & Luân chuyển
-- Mô tả: Chi tiết kết quả kiểm kê từng hồ sơ minh chứng trong hộp (Nhóm 2 & Nhóm 4)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS box_inventory_item (
    id SERIAL PRIMARY KEY,
    inventory_id INTEGER NOT NULL REFERENCES box_inventory(id) ON DELETE CASCADE,
    evidence_id INTEGER NOT NULL REFERENCES evidence(id) ON DELETE CASCADE,
    check_status VARCHAR(20) NOT NULL CHECK (check_status IN ('MATCHED','MISSING','DAMAGED','MISPLACED'))
);

CREATE INDEX IF NOT EXISTS idx_invi_inv ON box_inventory_item (inventory_id);
CREATE INDEX IF NOT EXISTS idx_invi_ev ON box_inventory_item (evidence_id);

-- -----------------------------------------------------------------------------
-- Bảng: report_template | Cụm: 4.6. Ma trận & Báo cáo
-- Mô tả: Mẫu báo cáo tổng hợp và Ma trận minh chứng (Word/Excel/PDF) (Nhóm 2 & Nhóm 7)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS report_template (
    id SERIAL PRIMARY KEY,
    code VARCHAR(40) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    template_file_id INTEGER REFERENCES stored_file(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_rtpl_code ON report_template (code);

-- -----------------------------------------------------------------------------
-- Bảng: report_run | Cụm: 4.6. Ma trận & Báo cáo
-- Mô tả: Lịch sử kết xuất và đóng băng (Snapshot) Ma trận / Báo cáo SAR (Nhóm 2 & Nhóm 7)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS report_run (
    id SERIAL PRIMARY KEY,
    template_id INTEGER NOT NULL REFERENCES report_template(id) ON DELETE RESTRICT,
    program_id INTEGER NOT NULL REFERENCES training_program(id) ON DELETE CASCADE,
    version_id INTEGER NOT NULL REFERENCES standard_set_version(id) ON DELETE CASCADE,
    output_format VARCHAR(10) NOT NULL CHECK (output_format IN ('XLSX','DOCX','PDF','JSON')),
    output_file_id INTEGER REFERENCES stored_file(id) ON DELETE SET NULL,
    generated_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    generated_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_rrun_tpl ON report_run (template_id);
CREATE INDEX IF NOT EXISTS idx_rrun_prog ON report_run (program_id);
CREATE INDEX IF NOT EXISTS idx_rrun_ver ON report_run (version_id);

-- -----------------------------------------------------------------------------
-- Bảng: audit_log | Cụm: 4.7. Hệ thống & Audit
-- Mô tả: Nhật ký kiểm toán toàn hệ thống (Truy vết ai làm gì, lúc nào, giá trị cũ/mới) (Nhóm 2, 6 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS audit_log (
    id BIGSERIAL PRIMARY KEY,
    actor_id INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    action VARCHAR(60) NOT NULL,
    object_type VARCHAR(40) NOT NULL,
    object_id VARCHAR(40) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    occurred_at TIMESTAMPTZ NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_audit_actor ON audit_log (actor_id);
CREATE INDEX IF NOT EXISTS idx_audit_action ON audit_log (action);
CREATE INDEX IF NOT EXISTS idx_audit_obj ON audit_log (object_type);
CREATE INDEX IF NOT EXISTS idx_audit_time ON audit_log (occurred_at);

-- -----------------------------------------------------------------------------
-- Bảng: glossary_term | Cụm: 4.7. Hệ thống & Audit
-- Mô tả: Từ điển thuật ngữ chuyên ngành Kiểm định Việt – Anh chuẩn hóa (Nhóm 9) (Nhóm 2 & Nhóm 9)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS glossary_term (
    id SERIAL PRIMARY KEY,
    term_vi VARCHAR(200) UNIQUE NOT NULL,
    term_en VARCHAR(200) NOT NULL,
    domain VARCHAR(50) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_gloss_vi ON glossary_term (term_vi);
CREATE INDEX IF NOT EXISTS idx_gloss_en ON glossary_term (term_en);

-- -----------------------------------------------------------------------------
-- Bảng: backup_job | Cụm: 4.7. Hệ thống & Audit
-- Mô tả: Lịch sử sao lưu & phục hồi cơ sở dữ liệu PostgreSQL (Nhóm 2) (Nhóm 2)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS backup_job (
    id SERIAL PRIMARY KEY,
    backup_file_path VARCHAR(500) NOT NULL,
    status VARCHAR(15) NOT NULL CHECK (status IN ('RUNNING','SUCCESS','FAILED')),
    performed_by INTEGER NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL
);


-- -----------------------------------------------------------------------------
-- Bảng: system_setting | Cụm: 4.7. Hệ thống & Audit
-- Mô tả: Tham số cấu hình toàn hệ thống (Watermark, Bảo mật, Dung lượng tệp) (Nhóm 2, 6 & 8)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS system_setting (
    key VARCHAR(80) PRIMARY KEY,
    value TEXT NOT NULL,
    description VARCHAR(300),
    updated_by INTEGER REFERENCES app_user(id) ON DELETE SET NULL,
    updated_at TIMESTAMPTZ NOT NULL
);


-- =============================================================================
-- CÁC SQL VIEW TÍCH HỢP PHỤC VỤ NHÓM 7 (MA TRẬN) & NHÓM 8 (DASHBOARD & PORTAL)
-- =============================================================================

-- 1. View Ma trận Minh chứng - Tiêu chí - Hộp lưu trữ - Phiên bản hiện hành
CREATE OR REPLACE VIEW v_evidence_matrix AS
SELECT
    ss.code AS standard_set_code,
    ssv.version_code,
    s.code AS standard_code,
    s.name AS standard_name,
    c.id AS criterion_id,
    c.code AS criterion_code,
    c.name AS criterion_name,
    c.is_mandatory,
    e.id AS evidence_id,
    e.evidence_code,
    e.title AS evidence_title,
    e.title_en AS evidence_title_en,
    e.overall_status,
    ev.version_no AS current_version_no,
    b.box_code,
    sl.name AS storage_location_name,
    el.relevance_type,
    el.usage_note
FROM criterion c
JOIN standard s ON c.standard_id = s.id
JOIN standard_set_version ssv ON c.version_id = ssv.id
JOIN standard_set ss ON ssv.set_id = ss.id
LEFT JOIN evidence_link el ON el.criterion_id = c.id
LEFT JOIN evidence e ON el.evidence_id = e.id AND e.is_deleted = FALSE
LEFT JOIN evidence_current_version ecv ON ecv.evidence_id = e.id AND ecv.language_code = 'vi'
LEFT JOIN evidence_version ev ON ecv.version_id = ev.id
LEFT JOIN evidence_placement ep ON ep.evidence_id = e.id
LEFT JOIN box b ON ep.box_id = b.id
LEFT JOIN storage_location sl ON b.location_id = sl.id;

-- 2. View Độ bao phủ Tiêu chí (Criterion Coverage) cho Dashboard Nhóm 8 & Báo cáo Nhóm 7
CREATE OR REPLACE VIEW v_criterion_coverage AS
SELECT
    c.id AS criterion_id,
    c.code AS criterion_code,
    c.name AS criterion_name,
    c.is_mandatory,
    COUNT(DISTINCT el.evidence_id) AS total_linked_evidences,
    COUNT(DISTINCT CASE WHEN e.overall_status = 'APPROVED' THEN e.id END) AS approved_evidences,
    COALESCE(cc.status, 'PENDING') AS compliance_status,
    cc.self_score
FROM criterion c
LEFT JOIN evidence_link el ON el.criterion_id = c.id
LEFT JOIN evidence e ON el.evidence_id = e.id AND e.is_deleted = FALSE
LEFT JOIN criterion_compliance cc ON cc.criterion_id = c.id
GROUP BY c.id, c.code, c.name, c.is_mandatory, cc.status, cc.self_score;

-- 3. View Cổng chỉ đọc Đoàn Đánh giá ngoài (Chỉ hiển thị Minh chứng APPROVED và thuộc Session)
CREATE OR REPLACE VIEW v_portal_published_evidences AS
SELECT
    acs.id AS session_id,
    acs.code AS session_code,
    acs.allow_download,
    acs.watermark_template,
    e.id AS evidence_id,
    e.evidence_code,
    e.title,
    e.title_en,
    e.document_number,
    e.issue_date,
    ev.id AS version_id,
    ev.version_no,
    sf.storage_path AS pdf_path,
    sf.sha256_hash,
    b.box_code,
    b.qr_code_payload,
    sl.name AS physical_location
FROM session_evidence se
JOIN accreditation_session acs ON se.session_id = acs.id
JOIN evidence e ON se.evidence_id = e.id
JOIN evidence_current_version ecv ON ecv.evidence_id = e.id AND ecv.language_code = 'vi'
JOIN evidence_version ev ON ecv.version_id = ev.id
LEFT JOIN stored_file sf ON ev.pdf_file_id = sf.id
LEFT JOIN evidence_placement ep ON ep.evidence_id = e.id
LEFT JOIN box b ON ep.box_id = b.id
LEFT JOIN storage_location sl ON b.location_id = sl.id
WHERE e.overall_status = 'APPROVED' AND ev.status = 'APPROVED' AND e.is_deleted = FALSE;

-- 4. Trigger bảo vệ bất biến: Không cho phép xóa vật lý hồ sơ minh chứng đã APPROVED
CREATE OR REPLACE FUNCTION fn_prevent_delete_approved_evidence()
RETURNS TRIGGER AS $$
BEGIN
    IF OLD.overall_status = 'APPROVED' THEN
        RAISE EXCEPTION 'Không được phép xóa hồ sơ minh chứng đã phê duyệt (Mã: %). Vui lòng tạo phiên bản mới hoặc sử dụng Soft Delete.', OLD.evidence_code;
    END IF;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_prevent_delete_approved_evidence ON evidence;
CREATE TRIGGER trg_prevent_delete_approved_evidence
BEFORE DELETE ON evidence
FOR EACH ROW EXECUTE FUNCTION fn_prevent_delete_approved_evidence();

COMMIT;