
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select unique_key
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Service_Request`
where unique_key is null



  
  
      
    ) dbt_internal_test