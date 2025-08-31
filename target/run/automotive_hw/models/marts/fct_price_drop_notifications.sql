

  create or replace view `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`fct_price_drop_notifications`
  OPTIONS()
  as with drops as (
  select * from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`int_price_changes`
),
searches as (
  select *
  from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_user_searches`
  where deleted_at is null
)
select
  s.user_id,
  d.listing_id,
  d.make_key,
  d.model_key,
  d.prev_price    as old_price,
  d.new_price,
  d.drop_abs,
  d.drop_pct,
  d.last_modified_ts as drop_ts
from drops d
join searches s
  on (s.make_key  is null or s.make_key  = d.make_key)
 and (s.model_key is null or s.model_key = d.model_key)
 and (s.price_min is null or d.new_price >= s.price_min)
 and (s.price_max is null or d.new_price <= s.price_max);

