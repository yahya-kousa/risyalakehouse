
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select station_id
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Transit_Station`
where station_id is null



  
  
      
    ) dbt_internal_test