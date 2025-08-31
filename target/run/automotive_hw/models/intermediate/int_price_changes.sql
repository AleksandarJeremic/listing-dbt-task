

  create or replace view `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`int_price_changes`
  OPTIONS()
  as with ordered as (
  select
    listing_id,
    make_key,
    model_key,
    status,
    last_modified_ts,
    price,
    lag(price) over (partition by listing_id order by last_modified_ts) as prev_price
  from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_listings_events`
),

drops as (
  select
    listing_id,
    make_key,
    model_key,
    last_modified_ts,
    prev_price,
    price as new_price,
    (prev_price - price) as drop_abs,
    safe_divide(prev_price - price, nullif(prev_price,0)) as drop_pct
  from ordered
  where prev_price is not null
    and price < prev_price
    and status = 'activated' 
)

select * from drops;

