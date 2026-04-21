
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_mrt`.`council_member`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    t3.district_name AS council_district_name,
    AVG(2025 - t2.yearbuilt) AS average_building_age_years,
    SUM(t2.unitsres) AS total_residential_units,
    COUNT(t1.unique_key) AS total_311_requests
FROM
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Service_Request` AS t1
INNER JOIN
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Property_Lot` AS t2
    ON t1.bbl = t2.bbl
INNER JOIN
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Council_District` AS t3
    ON t2.council_district = t3.district_geo_id
WHERE
    t2.unitsres > 0
    AND t2.yearbuilt IS NOT NULL
GROUP BY 1
ORDER BY total_311_requests DESC
    );
  