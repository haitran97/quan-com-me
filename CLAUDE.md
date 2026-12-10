# Ghi chú cho Claude khi làm việc với repo này

- Repo này là **nguồn chính** của game. Sửa `public/index.html`, commit lên `main`; Netlify tự triển khai tới https://comnhaminh.netlify.app.
- Trả lời người dùng bằng tiếng Việt. Người dùng không phải lập trình viên: giải thích ngắn, không thuật ngữ.
- Không commit `public/config.js` (được tạo lúc build). Không bao giờ đưa khoá Supabase service_role/secret vào repo.
- Phần lưu mây (đối tượng `CLOUD` trong index.html) tự tắt khi không có `window.QCM_CONFIG` hợp lệ. Giữ nguyên hành vi đó để game vẫn chạy được offline và trên Claude artifact.
- Bản trên Claude artifact (claude.ai/artifact/CUbhfE31XmPx4d48fBSEkB, đang công khai) dùng cùng index.html nhưng bỏ thẻ `<script src="config.js">`; ảnh ở `img/`.
- Đổi lược đồ dữ liệu: cập nhật `supabase/setup.sql` (viết kiểu chạy lại được: `create or replace`, `if not exists`) và nhắc người dùng chạy lại trong SQL Editor.
- Trước khi commit: kiểm tra cú pháp JS (`node --check` trên script trích ra) và chơi thử bằng Playwright.
