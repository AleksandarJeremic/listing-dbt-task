
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select listing_id
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`rpt_overpriced_listings`
where listing_id is null



  
  
      
    ) dbt_internal_test