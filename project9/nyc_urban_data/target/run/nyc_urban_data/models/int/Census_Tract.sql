
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Census_Tract`
      
    
    

    
    OPTIONS()
    as (
      WITH demographics AS (
    SELECT *
    FROM `risyalakehouse`.`dbt_nyc_urban_data_stg`.`demographics`
),

borough AS (
    SELECT *
    FROM `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough`
)

SELECT DISTINCT
    d.geo_id                              AS fips_geo_id,
    CAST(d.bct2020 AS STRING)             AS bct2020,
    d.geo_name                            AS tract_name,
    b.borough_code                        AS borough_code,
    d._data_source                        AS _data_source,
    CURRENT_TIMESTAMP()                   AS _load_time
FROM demographics d
INNER JOIN borough b
    ON d.borough = b.borough_name
WHERE d.geo_type = 'CT2020'
    );
  