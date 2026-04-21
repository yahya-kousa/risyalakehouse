
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Transit_Station`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    b.station_id,
    b.station_name,
    b.borough_code,
    map.llm_response.transit_district_number AS transit_district,
    b.is_accessible,
    b.source_map,
    b.served_lines,
    b._data_source,
    b._load_time
FROM
    `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_transit_station_base` AS b
LEFT JOIN `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_transit_district` AS map
    ON b.station_id = map.station_id
WHERE
    b.station_id IS NOT NULL
    );
  