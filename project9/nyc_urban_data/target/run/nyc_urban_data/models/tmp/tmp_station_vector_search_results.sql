
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_station_vector_search_results`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    results.query.content AS crime_station_name_raw,
    CAST(results.base.canonical_id AS INT64) AS station_id,
    results.base.content AS canonical_station_name,
    results.distance
FROM
    VECTOR_SEARCH(
        table `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_Canonical_Station_Embeddings`, 'embedding',
        table `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_Crime_Query_Embeddings`, 'embedding',
        top_k => 1,
        distance_type => 'EUCLIDEAN'
    ) AS results
    );
  