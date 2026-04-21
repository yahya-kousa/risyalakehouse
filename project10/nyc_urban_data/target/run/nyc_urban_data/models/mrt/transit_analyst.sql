
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_mrt`.`transit_analyst`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    t1.cmplnt_fr_dt AS complaint_date,
    t2.station_id AS transit_station_id,
    t2.station_name,
    t2.transit_district,
    t3.borough_name,
    COUNT(t1.cmplnt_num) AS daily_crime_count
FROM
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Crime_Incident` AS t1
INNER JOIN
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Transit_Station` AS t2
    ON t1.station_id = t2.station_id
INNER JOIN
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS t3
    ON t2.borough_code = t3.borough_code
WHERE
    (t1.law_cat_cd = 'FELONY' OR t1.law_cat_cd = 'MISDEMEANOR')
    AND t1.cmplnt_fr_dt IS NOT NULL
GROUP BY
    1, 2, 3, 4, 5
ORDER BY 6 DESC
    );
  