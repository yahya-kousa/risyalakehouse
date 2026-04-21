
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_stg`.`traffic_volume`
      
    
    

    
    OPTIONS()
    as (
      with stg_traffic_volume as (
  select
    requestid as request_id,
    boro as borough,
    yr,
    m,
    d,
    hh,
    mm,
    vol,
    segmentid as segment_id,
    wktgeom,
    street,
    fromst,
    tost,
    direction,
    _data_source,
    _load_time
  from
`risyalakehouse`.`nyc_urban_data_raw`.`traffic_volume`
    )
    select * from stg_traffic_volume
    );
  