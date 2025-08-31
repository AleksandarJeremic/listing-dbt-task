
    
    

with all_values as (

    select
        status as value_field,
        count(*) as n_records

    from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_listings_latest`
    group by status

)

select *
from all_values
where value_field not in (
    'activated','deactivated','removed','draft'
)


