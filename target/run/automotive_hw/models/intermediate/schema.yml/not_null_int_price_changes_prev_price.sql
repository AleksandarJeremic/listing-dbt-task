
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select prev_price
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`int_price_changes`
where prev_price is null



  
  
      
    ) dbt_internal_test