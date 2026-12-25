-- Delivery charge and minimum cart settings used by the store. Safe to run again.
create or replace function arp_setting(k text, d numeric) returns numeric language sql stable security definer set search_path=public as
$$ select coalesce((select nullif(trim(value::text,'" '),'')::numeric from arp_settings where key=k),d) $$;
create or replace function arp_store_delivery() returns json language sql stable security definer set search_path=public as
$$ select json_build_object('free_ship_min',arp_setting('free_ship_min',999),'ship_fee',arp_setting('ship_fee',60),'cod_fee',arp_setting('cod_fee',30),'min_cart',arp_setting('min_cart',0)) $$;
grant execute on function arp_store_delivery() to anon,authenticated;
