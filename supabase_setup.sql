-- Run this ONCE in Supabase -> SQL Editor -> New query -> paste -> Run.
-- It creates the "analyses" table the backend uses to store each user's history.

create table if not exists public.analyses (
    id               bigint generated always as identity primary key,
    user_id          uuid        not null,
    filename         text,
    ats_score        double precision default 0,
    keyword_match    double precision default 0,
    missing_keywords jsonb       default '[]'::jsonb,
    created_at       timestamptz default now(),
    analysis_result  jsonb
);

create index if not exists analyses_user_id_idx on public.analyses (user_id, created_at desc);

-- The backend writes with the service_role key (bypasses RLS). Enabling RLS
-- keeps the table closed to the public anon key.
alter table public.analyses enable row level security;
