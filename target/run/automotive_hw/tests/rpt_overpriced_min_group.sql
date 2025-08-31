
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- fail if peer bucket size is below configured threshold
select *
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`rpt_overpriced_listings`
where group_listings < 5
  
  
      
    ) dbt_internal_test