
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select council_district as from_field
    from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Property_Lot`
    where council_district is not null
),

parent as (
    select district_geo_id as to_field
    from `risyalakehouse`.`dbt_nyc_urban_data_int`.`Council_District`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test