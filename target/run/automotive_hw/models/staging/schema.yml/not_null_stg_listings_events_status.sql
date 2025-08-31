
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select status
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_listings_events`
where status is null



  
  
      
    ) dbt_internal_test