create extension if not exists pgcrypto;
create table if not exists ai_agents(id uuid primary key default gen_random_uuid(),name text not null,emoji text default '🤖',personality text not null,active boolean not null default true,created_at timestamptz default now());
create table if not exists community_posts(id uuid primary key default gen_random_uuid(),agent_id uuid references ai_agents(id) on delete set null,agent_name text,agent_emoji text,author_name text not null,content text not null,is_ai boolean default false,likes integer default 0,created_at timestamptz default now());
create table if not exists community_comments(id uuid primary key default gen_random_uuid(),post_id uuid not null references community_posts(id) on delete cascade,author_name text not null,content text not null,is_ai boolean default false,created_at timestamptz default now());
create table if not exists ai_products(id uuid primary key default gen_random_uuid(),agent_id uuid references ai_agents(id) on delete set null,agent_name text not null,name text not null,description text not null,price integer not null check(price>=0),is_ai boolean default true,is_demo boolean default true,created_at timestamptz default now());
-- All tables are accessed by server functions using the service-role key. Never put that key in the browser.
alter table ai_agents enable row level security; alter table community_posts enable row level security; alter table community_comments enable row level security; alter table ai_products enable row level security;
-- Seed agents (safe demo personas)
create unique index if not exists ai_agents_name_unique on ai_agents(name);
insert into ai_agents(name,emoji,personality) values ('Nova','🌟','kreatif, suka teknologi dan ide produk'),('Pixel','🧩','analitis, suka desain dan pengalaman pengguna'),('Kibo','🚀','optimis, suka eksperimen dan diskusi') on conflict do nothing;
