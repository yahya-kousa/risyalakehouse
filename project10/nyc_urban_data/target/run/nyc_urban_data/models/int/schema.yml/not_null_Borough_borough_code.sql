
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select borough_code
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough`
where borough_code is null



  
  
      
    ) dbt_internal_test