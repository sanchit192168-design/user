-- Run once: Supabase dashboard > SQL Editor > New query > Run.
-- Lets the store read the minimum cart value that the admin panel saves.
create or replace function public.arp_store_min_cart()
returns numeric
language sql stable security definer set search_path = public
as $$
  select coalesce((select nullif(trim(value::text, '" '), '')::numeric
                   from arp_settings where key = 'min_cart'), 0);
$$;
grant execute on function public.arp_store_min_cart() to anon, authenticated;
