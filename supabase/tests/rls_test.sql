-- pgTAP tests for RLS. Run with: supabase test db
begin;
select plan(8);

-- All tables have RLS enabled (pg_tables has no rowsecurity column; use pg_class)
select is(
  (select count(*)::int from pg_class
     where relnamespace = 'public'::regnamespace
       and relname in ('profiles','posts','follows','likes','comments')
       and relrowsecurity = true),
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

-- Username check constraint exists (insert test would hit FK on auth.users first)
select ok(
  exists (
    select 1 from pg_constraint
    where conrelid = 'public.profiles'::regclass
      and contype = 'c'
      and pg_get_constraintdef(oid) like '%username%'
  ),
  'username check constraint exists'
);

-- No permissive USING(true) write policies (writes must be own-row scoped)
select is_empty(
  $$ select 1 from pg_policies
     where schemaname = 'public'
       and cmd in ('INSERT','UPDATE','DELETE')
       and (qual = 'true' or with_check = 'true') $$,
  'no permissive public-schema write policies'
);

select * from finish();
rollback;
