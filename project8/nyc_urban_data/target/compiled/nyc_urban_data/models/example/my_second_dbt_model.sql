-- Use the `ref` function to select from other models

select *
from `risyalakehouse`.`dbt_nyc_urban_data_stg`.`my_first_dbt_model`
where id = 1