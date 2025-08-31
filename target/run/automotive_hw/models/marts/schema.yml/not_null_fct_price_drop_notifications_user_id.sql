
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select user_id
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`fct_price_drop_notifications`
where user_id is null



  
  
      
    ) dbt_internal_test