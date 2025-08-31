
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select user_id
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_user_searches`
where user_id is null



  
  
      
    ) dbt_internal_test