
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Traffic_Snapshot`
      
    
    

    
    OPTIONS()
    as (
      SELECT
        ROW_NUMBER() OVER() AS traffic_volume_id,
        t1.request_id,
        t1.segment_id,
        CASE
                WHEN t1.borough = 'Manhattan' THEN '1'
                WHEN t1.borough = 'Bronx' THEN '2'
                WHEN t1.borough = 'Brooklyn' THEN '3'
                WHEN t1.borough = 'Queens' THEN '4'
                WHEN t1.borough = 'Staten Island' THEN '5'
                ELSE NULL
        END AS borough_code,

        TIMESTAMP(DATETIME(
                t1.yr,
                t1.m,
                t1.d,
                t1.hh,
                t1.mm,
                0
        )) AS request_timestamp,

        t1.vol AS volume,

        t1.wktgeom AS wkt_geometry,
        t1.street,
        t1.fromst AS from_street,
        t1.tost AS to_street,
        t1.direction,

        t1._data_source,
        CURRENT_TIMESTAMP() AS _load_time

FROM
        `risyalakehouse`.`dbt_nyc_urban_data_stg`.`traffic_volume` AS t1
WHERE
        t1.request_id IS NOT NULL
    );
  