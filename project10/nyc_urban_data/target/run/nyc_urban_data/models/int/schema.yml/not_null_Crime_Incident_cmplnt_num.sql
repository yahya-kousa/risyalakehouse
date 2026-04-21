
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select cmplnt_num
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Crime_Incident`
where cmplnt_num is null



  
  
      
    ) dbt_internal_test