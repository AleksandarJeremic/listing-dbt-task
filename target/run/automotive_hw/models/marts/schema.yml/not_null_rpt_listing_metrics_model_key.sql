
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select model_key
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`rpt_listing_metrics`
where model_key is null



  
  
      
    ) dbt_internal_test