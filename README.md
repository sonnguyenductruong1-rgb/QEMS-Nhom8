# QEMS — Hệ thống Quản lý Hồ sơ Minh chứng Kiểm định (Nhóm 8 — v6.0)

Phân hệ: **Giao diện Web & Cổng Đoàn kiểm định** — Nhóm 8 (Dũng, Nam, Sơn), Khoa CNTT, Trường ĐH Tài nguyên và Môi trường TP.HCM (HCMUNRE).
GVHD: **TS. Dương Thị Thúy Nga**.

## 1. Các điểm đã chỉnh sửa theo yêu cầu Giảng viên
- Nạp **100% dữ liệu thật** từ 2 file DOCX gốc vào `src/data/danh_muc_minh_chung.json` (**162 minh chứng Bộ GD&ĐT TT 04/2025** và **159 minh chứng AUN-QA v4.0**).
- **TreeView 3 cấp lồng nhau** (`Tiêu chuẩn > Tiêu chí > Minh chứng`), thu gọn mặc định (chỉ hiện 8 Tiêu chuẩn), có nút `Mở rộng hết` / `Thu gọn hết` và ô tìm nhanh tự mở rộng nhánh khớp.
- **Loại bỏ hoàn toàn:** Mã QR ở kho vật lý, menu *Năm học – Học kỳ*, file Excel trong minh chứng (chỉ dùng `.docx` và `.pdf`), và chữ *Ma trận* trên Cổng Đoàn đánh giá ngoài.
- **Phân quyền lọc ngay trên cây:** `Giảng viên (KS. Dũng)` chỉ thấy đúng TC 1, TC 3, TC 5; `Đoàn đánh giá ngoài` bật chế độ chỉ đọc tuyệt đối + Watermark chéo + khóa Tải/In/Copy (kể cả trong modal *Xem danh mục gốc*).
- **Tách file chuẩn GitHub:** 11 trang HTML độc lập (`index.html` + 10 trang `pages/*.html`), dùng chung `assets/css/qems.css` và `assets/js/components/appShell.js`.

## 2. Cách chạy nhanh tại máy
- Mở trực tiếp `index.html` bằng trình duyệt (Chrome/Edge) hoặc dùng **Live Server** trong VS Code.
- Tự chỉnh phân quyền hoặc menu tại: `assets/js/config/roles.js` và `assets/js/config/navigation.js`.

## 3. Lệnh đẩy lên GitHub cho các nhóm cùng sửa
```bash
git init
git add .
git commit -m "Cap nhat QEMS Nhom 8 v6.0 - Du lieu that 162 MOET va 159 AUN-QA"
git branch -M main
git remote add origin <link-repo-github>
git push -u origin main
```
