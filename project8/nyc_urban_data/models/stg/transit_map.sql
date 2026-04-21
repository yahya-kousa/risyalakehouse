with stg_transit_map as (
    select *
    from {{source ('nyc_urban_data_raw', 'transit_map')}}
    )
    select * from stg_transit_map