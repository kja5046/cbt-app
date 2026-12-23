create table public.question_attempts (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  question_id uuid not null references public.questions(id) on delete cascade,
  picked int,
  correct boolean not null,
  created_at timestamptz not null default now()
);
create index on public.question_attempts (user_id, created_at);
create index on public.question_attempts (question_id);
alter table public.question_attempts enable row level security;
create policy question_attempts_select_own on public.question_attempts for select to authenticated using (user_id = (select auth.uid()));
create policy question_attempts_insert_own on public.question_attempts for insert to authenticated with check (user_id = (select auth.uid()));
create policy question_attempts_delete_own on public.question_attempts for delete to authenticated using (user_id = (select auth.uid()));
grant select, insert, delete on public.question_attempts to authenticated;
