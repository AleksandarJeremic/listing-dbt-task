
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select id
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`stg_user_searches`
where id is null



  
  
      
    ) dbt_internal_test