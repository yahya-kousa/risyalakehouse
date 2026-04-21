SELECT DISTINCT
    t1.geo_id        AS nta_geo_id,
    t1.geo_name      AS nta_name,
    b.borough_code   AS borough_code,
    t1._data_source  AS _data_source,
    CURRENT_TIMESTAMP() AS _load_time
FROM {{ ref('demographics') }} AS t1
INNER JOIN {{ ref('Borough') }} AS b
    ON t1.borough = b.borough_name
WHERE t1.geo_type = 'NTA2020'