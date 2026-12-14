-- Quán Cơm Mẹ: RESET TIẾN TRÌNH của mọi người chơi, GIỮ tên + mã PIN.
-- Chạy trong Supabase > SQL Editor. KHÔNG hoàn tác được.
-- Sau khi chạy: ai mở game (đã đăng nhập) sẽ tự bỏ bản lưu cũ trên máy và bắt đầu lại Ngày 1;
-- bảng xếp hạng về 0 cho tới khi mọi người chơi lại.
update public.qcm_players
set save = '{}'::jsonb,
    earned = 0,
    best_day = 1,
    served = 0,
    rep = 3.5,
    updated_at = now();

-- Kiểm tra: số người chơi và tổng doanh thu (phải là 0)
select count(*) as so_nguoi_choi, sum(earned) as tong_doanh_thu from public.qcm_players;
