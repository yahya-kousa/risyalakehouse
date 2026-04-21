
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select district_geo_id
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Council_District`
where district_geo_id is null



  
  
      
    ) dbt_internal_test