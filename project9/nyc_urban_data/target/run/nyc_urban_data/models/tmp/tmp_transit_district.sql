
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_transit_district`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    t1.station_id,
    t1.station_name,
    t1.borough_code,
    AI.GENERATE(
        CONCAT(
            'What is the NYPD Transit District number for the subway station named ',
            t1.station_name,
            ' in Borough code ',
            t1.borough_code,
            '? Respond only with the number (e.g., "12" or "3"). Do not include any text or punctuation. Valid responses are 1,2,3,4,11,12,20,23,30,32,33,34. Do not respond with any other number than these.'
        ),
        connection_id => 'us-central1.vertex-ai-connection',
        endpoint => 'gemini-2.5-flash',
        model_params => JSON '{"generation_config":{"thinking_config": {"thinking_budget": 0}}, "tools": [{"googleSearch": {}}]}',
        output_schema => 'transit_district_number INT64'
    ) AS llm_response
FROM
    `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_transit_station_base` AS t1
WHERE t1.station_id IS NOT NULL
    );
  