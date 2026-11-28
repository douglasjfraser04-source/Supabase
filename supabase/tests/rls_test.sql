-- pgTAP tests for RLS. Run with: supabase test db
begin;
select plan(8);

-- All tables have RLS enabled
select results_eq(
  $$ select count(*)::int from pg_tables
     where schemaname = 'public'
       and tablename in ('profiles','posts','follows','likes','comments')
       and rowsecurity = true $$,
  5, 'RLS enabled on all app tables'
);

-- Policies exist for each table
select ok(
  exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'profiles'),
  'profiles has policies'
);
select ok(
  exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'posts'),
  'posts has policies'
);
select ok(
  exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'follows'),
  'follows has policies'
);
select ok(
  exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'likes'),
  'likes has policies'
);
select ok(
  exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'comments'),
  'comments has policies'
);

-- Username constraint rejects invalid usernames
select throws_ok(
  $$ insert into public.profiles (id, username) values (gen_random_uuid(), 'Bad Name!') $$,
  '23514', null, 'username check rejects invalid usernames'
);

-- No permissive USING(true) write policies (writes must be own-row scoped)
select is_empty(
  $$ select 1 from pg_policies
     where schemaname = 'public'
       and cmd in ('INSERT','UPDATE','DELETE')
       and (qual = 'true' or with_check = 'true') $$,
  'no permissive write policies'
);

select * from finish();
rollback;
