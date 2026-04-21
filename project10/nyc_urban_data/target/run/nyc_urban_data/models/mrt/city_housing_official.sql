
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_mrt`.`city_housing_official`
      
    
    

    
    OPTIONS()
    as (
      SELECT
        t2.ownername,
        COUNT(t1.unique_key) AS total_requests_count,
        COUNTIF(t1.status IN ('Open', 'In Progress', 'Assigned')) AS open_requests_count,
        AVG(
                CASE
                        WHEN t1.closed_date IS NOT NULL
                        THEN TIMESTAMP_DIFF(t1.closed_date, t1.created_date, HOUR)
                        ELSE NULL
                END
        ) / 24 AS avg_resolution_days,
        ARRAY_AGG(DISTINCT t1.complaint_type IGNORE NULLS) AS distinct_complaint_types
FROM
        `risyalakehouse`.`dbt_nyc_urban_data_int`.`Service_Request` AS t1
INNER JOIN
        `risyalakehouse`.`dbt_nyc_urban_data_int`.`Property_Lot` AS t2
        ON t1.bbl = t2.bbl
GROUP BY 1
ORDER BY 2 DESC
    );
  