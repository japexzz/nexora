create table public.products (id uuid primary key default gen_random_uuid(), title text not null, category text not null, description text not null, preview text, cover text, checkout text not null check (checkout ~ '^https://pay\.kiwify\.com\.br/'), price numeric(12,2) not null check(price>=0), created_at timestamptz default now());
alter table public.products enable row level security;
grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
create policy catalog_read on public.products for select to anon,authenticated using (true);
create policy admin_write on public.products for all to authenticated using ((auth.jwt()->'app_metadata'->>'role')='nexora_admin') with check ((auth.jwt()->'app_metadata'->>'role')='nexora_admin');
-- Depois de criar seu usuário no painel Authentication, substitua o email e execute separadamente:
-- update auth.users set raw_app_meta_data = coalesce(raw_app_meta_data,'{}'::jsonb) || '{"role":"nexora_admin"}'::jsonb where email = 'SEU_EMAIL';
