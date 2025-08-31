-- fail if any overpriced row has non-positive over_pct
select *
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`rpt_overpriced_listings`
where over_pct <= 0