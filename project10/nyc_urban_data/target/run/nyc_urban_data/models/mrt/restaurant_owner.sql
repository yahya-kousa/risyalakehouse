
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_mrt`.`restaurant_owner`
      
    
    

    
    OPTIONS()
    as (
      WITH BaseDemographics AS (
        SELECT
                t1.geo_id,
                t1.metric_code,
                t1.population_count,
                t2.tract_name,
                t3.borough_name
        FROM
                `risyalakehouse`.`dbt_nyc_urban_data_int`.`Demographic` AS t1
        INNER JOIN
                `risyalakehouse`.`dbt_nyc_urban_data_int`.`Census_Tract` AS t2
                ON t1.geo_id = t2.fips_geo_id
        INNER JOIN
                `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS t3
                ON t2.borough_code = t3.borough_code
        WHERE
                t1.geo_type = 'CT2020'
                AND t1.metric_code IN ('pop', 'HCHDmncn')
)
SELECT
        geo_id AS census_tract_fips_id,
        tract_name,
        borough_name,
        SUM(CASE WHEN metric_code = 'pop' THEN population_count ELSE 0 END) AS total_population_count,
        SUM(CASE WHEN metric_code = 'HCHDmncn' THEN population_count ELSE 0 END) AS hispanic_dominican_population_count
FROM
        BaseDemographics
GROUP BY 1, 2, 3
ORDER BY 5 DESC
    );
  