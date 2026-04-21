with stg_transit_map as (
    select *
    from `risyalakehouse`.`nyc_urban_data_raw`.`transit_map`
    )
    select * from stg_transit_map