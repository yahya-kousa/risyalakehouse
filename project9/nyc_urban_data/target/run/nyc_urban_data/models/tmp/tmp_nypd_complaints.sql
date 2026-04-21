
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_nypd_complaints`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    CAST(station_id AS STRING) AS canonical_id,
    station_name AS content,
    'Canonical' AS source_type
FROM
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Transit_Station`
UNION DISTINCT
SELECT
    NULL AS canonical_id,
    t1.station_name AS content,
    'Crime' AS source_type
FROM
    `risyalakehouse`.`dbt_nyc_urban_data_stg`.`nypd_complaints_historic` AS t1
WHERE
    t1.station_name IS NOT NULL
GROUP BY 2
    );
  