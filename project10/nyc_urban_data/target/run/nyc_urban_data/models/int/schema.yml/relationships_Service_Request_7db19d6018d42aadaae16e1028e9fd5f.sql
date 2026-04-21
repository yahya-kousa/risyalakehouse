
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select taxi_company_borough_code as from_field
    from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Service_Request`
    where taxi_company_borough_code is not null
),

parent as (
    select borough_code as to_field
    from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test