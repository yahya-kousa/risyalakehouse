
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select nta_geo_id
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Neighborhood_Tabulation_Area`
where nta_geo_id is null



  
  
      
    ) dbt_internal_test