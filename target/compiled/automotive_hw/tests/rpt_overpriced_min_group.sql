-- fail if peer bucket size is below configured threshold
select *
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`rpt_overpriced_listings`
where group_listings < 5