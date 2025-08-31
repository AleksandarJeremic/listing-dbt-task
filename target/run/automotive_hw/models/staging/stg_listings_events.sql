

  create or replace view `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_listings_events`
  OPTIONS()
  as select
  cast(id as int64)                         as listing_id,
  created_time                              as created_ts,
  body_color                                as body_color,
  cast(first_registration_year as int64)    as first_registration_year,
  cast(horse_power as int64)                as horse_power,
  cast(gears as int64)                      as gears,
  last_modified_time                        as last_modified_ts,
  status                                    as status,          
  cast(seller_id as int64)                  as seller_id,
  make_key                                  as make_key,         
  model_key                                 as model_key,        
  cast(price as float64)                    as price
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`listings`;

