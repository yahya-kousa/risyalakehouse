
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        geo_id, geo_type, metric_code
    from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Demographic`
    group by geo_id, geo_type, metric_code
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test