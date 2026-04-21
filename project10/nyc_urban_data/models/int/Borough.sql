with int_demographics as (
    select * from {{ ref('demographics') }}
)

select distinct
    cast(geo_id as string) as borough_code,
    borough as borough_name,
    _data_source,
    current_timestamp() as _load_time
from int_demographics
where geo_type = 'Boro2020'
    and orig_order is not null
