-- fail if peer bucket size is below configured threshold
select *
from {{ ref('rpt_overpriced_listings') }}
where group_listings < {{ var('min_group_size', 5) }}