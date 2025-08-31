with latest as (
  select *
  from {{ ref('stg_listings_latest') }}
  where status = 'activated'
    and model_key is not null
    and first_registration_year is not null
    and horse_power is not null
),

bucketed as (
  select
    listing_id,
    model_key,
    price,
    cast(floor(first_registration_year / {{ var('year_bucket') }}) * {{ var('year_bucket') }} as int64) as year_bucket,
    cast(floor(horse_power / {{ var('hp_bucket') }}) * {{ var('hp_bucket') }} as int64)               as hp_bucket
  from latest
),

peer_stats as (
  select
    model_key, year_bucket, hp_bucket,
    count(*)   as cnt,
    avg(price) as avg_price
  from bucketed
  group by 1,2,3
)

select
  b.listing_id,
  b.model_key,
  b.year_bucket,
  b.hp_bucket,
  round(b.price, 0)                               as price,
  round(p.avg_price, 0)                           as peer_avg_price,
  round((b.price / p.avg_price - 1.0) * 100, 2)   as over_pct,
  p.cnt                                           as peer_count
from bucketed b
join peer_stats p using (model_key, year_bucket, hp_bucket)
where p.cnt >= {{ var('min_group_size') }}
  and b.price > p.avg_price * (1.0 + {{ var('overpriced_pct') }})
order by over_pct desc
