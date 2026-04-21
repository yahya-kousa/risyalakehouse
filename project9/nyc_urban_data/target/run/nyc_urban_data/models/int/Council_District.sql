
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Council_District`
      
    
    

    
    OPTIONS()
    as (
      SELECT DISTINCT
    t1.geo_id        AS district_geo_id,
    t1.geo_name      AS district_name,
    b.borough_code   AS borough_code,
    t1._data_source  AS _data_source,
    CURRENT_TIMESTAMP() AS _load_time
FROM `risyalakehouse`.`dbt_nyc_urban_data_stg`.`demographics` AS t1
INNER JOIN `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS b
    ON SPLIT(t1.borough)[SAFE_OFFSET(0)] LIKE b.borough_name
WHERE t1.geo_type = 'CCD2023'
    );
  