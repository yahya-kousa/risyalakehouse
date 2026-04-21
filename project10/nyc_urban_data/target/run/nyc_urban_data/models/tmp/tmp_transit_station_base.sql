
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_transit_station_base`
      
    
    

    
    OPTIONS()
    as (
      SELECT DISTINCT
    FARM_FINGERPRINT(CONCAT(t1.station_name, t1.borough, t1.served_lines)) AS station_id,
    t1.station_name,
    b.borough_code,
    t1.is_accessible,
    t1.source_map,
    SPLIT(t1.served_lines, ',') AS served_lines,
    t1._data_source,
    CURRENT_TIMESTAMP() AS _load_time
FROM `risyalakehouse`.`dbt_nyc_urban_data_stg`.`transit_map` AS t1
LEFT JOIN `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS b
    ON LOWER(
        CASE
            WHEN LOWER(t1.borough) IN ('the bronx', 'bronx') THEN 'bronx'
            ELSE LOWER(t1.borough)
        END
    ) = LOWER(b.borough_name)
WHERE 
    FARM_FINGERPRINT(CONCAT(t1.station_name, t1.borough, t1.served_lines)) IS NOT NULL
    );
  