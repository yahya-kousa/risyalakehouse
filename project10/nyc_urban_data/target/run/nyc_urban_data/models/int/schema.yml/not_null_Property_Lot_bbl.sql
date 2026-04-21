
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select bbl
from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Property_Lot`
where bbl is null



  
  
      
    ) dbt_internal_test