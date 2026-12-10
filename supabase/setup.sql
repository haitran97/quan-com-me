-- ==========================================================
--  Quán Cơm Mẹ · cài đặt cơ sở dữ liệu trên Supabase
--  Dán toàn bộ file này vào Supabase > SQL Editor > New query > Run
-- ==========================================================
create schema if not exists extensions;
create extension if not exists pgcrypto with schema extensions;

create table if not exists public.qcm_players (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  name_key    text not null unique,          -- tên viết thường, để không trùng
  pin_hash    text not null,                 -- mã PIN đã băm, không lưu PIN gốc
  save        jsonb not null default '{}'::jsonb,
  earned      bigint not null default 0,     -- tổng doanh thu (nghìn đồng)
  best_day    int not null default 1,
  served      int not null default 0,
  rep         numeric(3,1) not null default 3.5,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- Khoá bảng: trình duyệt không đọc/ghi thẳng được, chỉ đi qua các hàm bên dưới
alter table public.qcm_players enable row level security;
revoke all on public.qcm_players from anon, authenticated;

-- Tạo người chơi mới
create or replace function public.qcm_register(p_name text, p_pin text)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare v_name text := btrim(coalesce(p_name,'')); r public.qcm_players;
begin
  if char_length(v_name) < 2 or char_length(v_name) > 20 then raise exception 'Tên cần từ 2 đến 20 ký tự.'; end if;
  if coalesce(p_pin,'') !~ '^[0-9]{4,6}$' then raise exception 'Mã PIN gồm 4 đến 6 chữ số.'; end if;
  insert into public.qcm_players(name, name_key, pin_hash)
  values (v_name, lower(v_name), crypt(p_pin, gen_salt('bf', 8)))
  returning * into r;
  return jsonb_build_object('name', r.name, 'save', r.save);
exception when unique_violation then
  raise exception 'Tên này đã có người dùng, hãy chọn tên khác hoặc Đăng nhập.';
end $$;

-- Đăng nhập: trả về tiến trình đã lưu
create or replace function public.qcm_login(p_name text, p_pin text)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare r public.qcm_players;
begin
  select * into r from public.qcm_players where name_key = lower(btrim(coalesce(p_name,'')));
  if not found or r.pin_hash <> crypt(coalesce(p_pin,''), r.pin_hash) then
    raise exception 'Sai tên hoặc mã PIN.';
  end if;
  return jsonb_build_object('name', r.name, 'save', r.save);
end $$;

-- Lưu tiến trình
create or replace function public.qcm_save(p_name text, p_pin text, p_save jsonb,
  p_earned bigint, p_day int, p_served int, p_rep numeric)
returns boolean language plpgsql security definer set search_path = public, extensions as $$
declare r public.qcm_players;
begin
  select * into r from public.qcm_players where name_key = lower(btrim(coalesce(p_name,'')));
  if not found or r.pin_hash <> crypt(coalesce(p_pin,''), r.pin_hash) then
    raise exception 'Sai tên hoặc mã PIN.';
  end if;
  if octet_length(p_save::text) > 30000 then raise exception 'Dữ liệu lưu quá lớn.'; end if;
  update public.qcm_players set
    save = p_save,
    earned = greatest(0, least(coalesce(p_earned,0), 100000000)),
    best_day = greatest(best_day, least(coalesce(p_day,1), 10000)),
    served = greatest(0, least(coalesce(p_served,0), 1000000)),
    rep = greatest(1, least(coalesce(p_rep,3.5), 5)),
    updated_at = now()
  where id = r.id;
  return true;
end $$;

-- Bảng xếp hạng (chỉ trả tên và thành tích, không trả PIN)
create or replace function public.qcm_top(p_limit int default 30)
returns table(name text, earned bigint, best_day int, served int, rep numeric)
language sql security definer set search_path = public as $$
  select name, earned, best_day, served, rep from public.qcm_players
  order by earned desc, served desc, created_at asc
  limit least(greatest(coalesce(p_limit,30),1),50);
$$;

revoke all on function public.qcm_register(text,text) from public;
revoke all on function public.qcm_login(text,text) from public;
revoke all on function public.qcm_save(text,text,jsonb,bigint,int,int,numeric) from public;
revoke all on function public.qcm_top(int) from public;
grant execute on function public.qcm_register(text,text) to anon, authenticated;
grant execute on function public.qcm_login(text,text) to anon, authenticated;
grant execute on function public.qcm_save(text,text,jsonb,bigint,int,int,numeric) to anon, authenticated;
grant execute on function public.qcm_top(int) to anon, authenticated;
