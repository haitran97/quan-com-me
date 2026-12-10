#!/bin/sh
# Tạo public/config.js từ biến môi trường của Netlify (Site configuration > Environment variables):
#   QCM_SUPABASE_URL  = Project URL của Supabase (https://xxxx.supabase.co)
#   QCM_SUPABASE_KEY  = khoá anon / publishable (KHÔNG dùng service_role / secret)
# Thiếu biến thì game vẫn chạy, chỉ tắt lưu mây và bảng xếp hạng.
set -e
OUT=public/config.js
case "$QCM_SUPABASE_KEY" in
  sb_secret_*|*service_role*) echo "LỖI: QCM_SUPABASE_KEY là khoá bí mật. Hãy dùng khoá anon/publishable." >&2; exit 1;;
esac
if [ -n "$QCM_SUPABASE_URL" ] && [ -n "$QCM_SUPABASE_KEY" ]; then
  printf 'window.QCM_CONFIG = { url: "%s", anonKey: "%s" };\n' "$QCM_SUPABASE_URL" "$QCM_SUPABASE_KEY" > "$OUT"
  echo "config.js: đã bật lưu mây"
else
  printf 'window.QCM_CONFIG = {}; // chưa khai báo QCM_SUPABASE_URL / QCM_SUPABASE_KEY trên Netlify\n' > "$OUT"
  echo "config.js: CHƯA có biến môi trường, game chạy chế độ lưu trên máy"
fi
