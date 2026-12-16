# Ghi chú cho Claude khi làm việc với repo này

- Repo này là **nguồn chính** của game. Sửa `public/index.html`; Netlify tự triển khai nhánh `main` tới https://comnhaminh.netlify.app.
- **Tiết kiệm credit Netlify** (gói Free 300 credit/tháng, mỗi lần đăng lên `main` tốn 15): làm việc trên nhánh `dev`, đẩy `dev` lên GitHub (không tốn credit), cập nhật bản Claude artifact để người dùng chơi thử. Chỉ gộp `dev` vào `main` khi người dùng bảo "đưa lên web", gộp nhiều thay đổi một lần.
- Trả lời người dùng bằng tiếng Việt. Người dùng không phải lập trình viên: giải thích ngắn, không thuật ngữ.
- Không commit `public/config.js` (được tạo lúc build). Không bao giờ đưa khoá Supabase service_role/secret vào repo.
- Phần lưu mây (đối tượng `CLOUD` trong index.html) tự tắt khi không có `window.QCM_CONFIG` hợp lệ. Giữ nguyên hành vi đó để game vẫn chạy được offline và trên Claude artifact.
- Bản trên Claude artifact (claude.ai/artifact/CUbhfE31XmPx4d48fBSEkB, đang công khai) dùng cùng index.html nhưng bỏ thẻ `<script src="config.js">`; ảnh ở `img/`.
- Đổi lược đồ dữ liệu: cập nhật `supabase/setup.sql` (viết kiểu chạy lại được: `create or replace`, `if not exists`) và nhắc người dùng chạy lại trong SQL Editor.
- Ảnh trong `img/` được trình duyệt giữ 7 ngày (netlify.toml). Khi THAY ảnh cũ cùng tên, thêm `?v=<ngày>` vào chỗ dùng ảnh (CSS/HTML) để máy người chơi tải ảnh mới; ảnh tên mới thì không cần.
- Trước khi commit: kiểm tra cú pháp JS (`node --check` trên script trích ra) và chơi thử bằng Playwright.
