
    
    

with dbt_test__target as (

  select id as unique_field
  from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_user_searches`
  where id is not null

)

select
    unique_field,
    count(*) as n_records

from dbt_test__target
group by unique_field
having count(*) > 1


