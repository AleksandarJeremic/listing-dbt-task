-- fail if any overpriced row has non-positive over_pct
select *
from {{ ref('rpt_overpriced_listings') }}
where over_pct <= 0
