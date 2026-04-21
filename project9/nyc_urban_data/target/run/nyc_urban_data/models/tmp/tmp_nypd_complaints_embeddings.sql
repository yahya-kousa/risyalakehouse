
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_nypd_complaints_embeddings`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    t1.canonical_id,
    t1.content,
    t1.source_type,
    ml_generate_embedding_result AS embedding
FROM
    ML.GENERATE_EMBEDDING(
        MODEL `risyalakehouse.nyc_urban_data_model.embedding_model`,
        (
            SELECT
                canonical_id,
                content,
                source_type,
                content AS content_to_embed
            FROM
                `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_nypd_complaints`
        ),
        STRUCT(
            'SEMANTIC_SIMILARITY' AS task_type,
            TRUE AS flatten_json_output
        )
    ) AS t1
    );
  