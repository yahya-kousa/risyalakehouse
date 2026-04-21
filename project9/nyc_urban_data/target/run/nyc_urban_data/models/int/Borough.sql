
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough`
      
    
    

    
    OPTIONS()
    as (
      with int_demographics as (
    select * from `risyalakehouse`.`dbt_nyc_urban_data_stg`.`demographics`
)

select distinct
    cast(geo_id as string) as borough_code,
    borough as borough_name,
    _data_source,
    current_timestamp() as _load_time
from int_demographics
where geo_type = 'Boro2020'
    and orig_order is not null
    );
  