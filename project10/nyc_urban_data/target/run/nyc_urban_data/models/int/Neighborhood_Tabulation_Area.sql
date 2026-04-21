
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Neighborhood_Tabulation_Area`
      
    
    

    
    OPTIONS()
    as (
      SELECT DISTINCT
    t1.geo_id        AS nta_geo_id,
    t1.geo_name      AS nta_name,
    b.borough_code   AS borough_code,
    t1._data_source  AS _data_source,
    CURRENT_TIMESTAMP() AS _load_time
FROM `risyalakehouse`.`dbt_nyc_urban_data_stg`.`demographics` AS t1
INNER JOIN `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS b
    ON t1.borough = b.borough_name
WHERE t1.geo_type = 'NTA2020'
    );
  