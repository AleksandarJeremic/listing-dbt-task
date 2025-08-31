-- fail if any price drop is non-positive or pct out of (0,1]
select *
from `smg-ch-automotive-interview`.`aleksandar_jeremic_dataset`.`int_price_changes`
where drop_abs <= 0
   or drop_pct  <= 0
   or drop_pct  > 1