# Quán Cơm Mẹ

Game quán cơm bình dân: tiếp khách, xúc cơm theo sức ăn, thối tiền, dọn bàn. Lấy cảm hứng từ quán **Cơm Nhà Mình** (17 Xuân La, Tây Hồ, Hà Nội).

- Chơi: https://comnhaminh.netlify.app
- Mỗi commit lên `main` → Netlify tự triển khai (khoảng 1 phút).

## Cấu trúc
| Đường dẫn | Nội dung |
|---|---|
| `public/index.html` | Toàn bộ game (HTML/CSS/JS một file) |
| `public/img/` | Tranh món ăn (`t*`, `p*`), nhân vật (`c_*`), bối cảnh (`bg_*`) |
| `scripts/make-config.sh` | Netlify chạy lúc triển khai để tạo `public/config.js` từ biến môi trường |
| `supabase/setup.sql` | Tạo bảng người chơi + 4 hàm RPC (chạy 1 lần trong Supabase SQL Editor) |
| `netlify.toml` | Cấu hình triển khai Netlify |

## Biến môi trường trên Netlify
- `QCM_SUPABASE_URL`: Project URL của Supabase
- `QCM_SUPABASE_KEY`: khoá anon/publishable (không dùng service_role/secret; script sẽ chặn)

## Chạy thử trên máy
Mở `public/index.html` bằng trình duyệt. Không có `config.js` thì game tự lưu trên máy, ẩn đăng nhập.
