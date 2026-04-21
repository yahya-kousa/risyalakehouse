
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select station_id as from_field
    from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Crime_Incident`
    where station_id is not null
),

parent as (
    select station_id as to_field
    from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Transit_Station`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test