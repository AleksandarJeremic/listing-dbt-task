

  create or replace view `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_user_searches`
  OPTIONS()
  as select
  id,
  user_id,
  created_at            as created_at,
  deleted_at            as deleted_at, 
  search_params_json    as search_params_json,
  json_value(search_params_json, '$.make_key')   as make_key,
  json_value(search_params_json, '$.model_key')  as model_key,
  cast(json_value(search_params_json, '$.price_min') as int64)  as price_min,
  cast(json_value(search_params_json, '$.price_max') as int64)  as price_max,
  json_value(search_params_json, '$.color')      as color,
  cast(json_value(search_params_json, '$.horse_power_min') as int64) as hp_min,
  cast(json_value(search_params_json, '$.first_registration_year_min') as int64) as fry_min
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`users_and_saved_searches`;

