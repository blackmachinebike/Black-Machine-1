-- ============================================================
--  ACTUALIZACIÓN 4 — córrela UNA vez en tu proyecto
--  Supabase > SQL Editor > New query > pega esto > Run
--  Agrega: inventario de temporada (bicicletas) para elegirlas
--  desde las notas de apartado.
-- ============================================================

create table if not exists public.inventario (
  id        text primary key,
  marca     text,
  modelo    text,
  rodado    text,
  color     text,
  talla     text,
  precio    numeric default 0,
  stock     int     default 0,
  temporada text,              -- ej. "Navidad 2026"
  activa    boolean default true,
  creada    timestamptz default now()
);

alter table public.inventario enable row level security;
drop policy if exists "acceso autenticado inventario" on public.inventario;
create policy "acceso autenticado inventario"
  on public.inventario for all to authenticated using (true) with check (true);

alter publication supabase_realtime add table public.inventario;
