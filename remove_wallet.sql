-- Run once in Supabase > SQL Editor. Switches off the wallet functions. No data is deleted.
do $$ declare f record; begin
 for f in select oid::regprocedure s from pg_proc where pronamespace='public'::regnamespace
   and (proname like 'arp\_wallet\_%' or proname like 'arp\_admin\_wallet%') loop
  execute format('revoke execute on function %s from public, anon, authenticated', f.s);
 end loop; end $$;
