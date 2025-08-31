

  create or replace view `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`rpt_listing_metrics`
  OPTIONS()
  as -- A) Average price drop per model (from actual drop events)
with drops as (
  select model_key, drop_abs, drop_pct
  from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`int_price_changes`
  where model_key is not null
),

a_avg_drop as (
  select
    model_key,
    avg(drop_abs) as avg_price_drop_abs,
    avg(drop_pct) as avg_price_drop_pct
  from drops
  group by model_key
),

-- B) Average number of days a car is on the platform, per model
life as (
  select
    listing_id,
    model_key,
    min(case when status = 'activated'                     then last_modified_ts end) as first_activated_ts,
    max(case when status in ('deactivated','removed')      then last_modified_ts end) as end_ts,
    max(last_modified_ts) as last_seen_ts
  from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_listings_events`
  group by listing_id, model_key
),

per_listing as (
  select
    model_key,
    date_diff(date(coalesce(end_ts, last_seen_ts)),
              date(first_activated_ts), day) as days_on_platform
  from life
  where first_activated_ts is not null
),

b_avg_days as (
  select
    model_key,
    avg(days_on_platform) as avg_days_on_platform
  from per_listing
  group by model_key
),

-- Combine both per-model metrics
final as (
  select
    coalesce(d.model_key, b.model_key) as model_key,
    d.avg_price_drop_abs,
    d.avg_price_drop_pct,
    b.avg_days_on_platform
  from a_avg_drop d
  full outer join b_avg_days b
    on d.model_key = b.model_key
)

select * from final;

