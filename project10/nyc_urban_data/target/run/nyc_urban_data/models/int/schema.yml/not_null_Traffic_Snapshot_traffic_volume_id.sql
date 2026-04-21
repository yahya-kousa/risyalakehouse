
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select traffic_volume_id
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Traffic_Snapshot`
where traffic_volume_id is null



  
  
      
    ) dbt_internal_test