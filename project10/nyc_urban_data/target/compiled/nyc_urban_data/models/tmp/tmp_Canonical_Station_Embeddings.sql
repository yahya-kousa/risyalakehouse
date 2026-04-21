SELECT
        canonical_id,
        content,
        embedding
FROM
        `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_nypd_complaints_embeddings`
WHERE
        source_type = 'Canonical'