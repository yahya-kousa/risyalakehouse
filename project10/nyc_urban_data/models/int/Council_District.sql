SELECT DISTINCT
    t1.geo_id        AS district_geo_id,
    t1.geo_name      AS district_name,
    b.borough_code   AS borough_code,
    t1._data_source  AS _data_source,
    CURRENT_TIMESTAMP() AS _load_time
FROM {{ ref('demographics') }} AS t1
INNER JOIN {{ ref('Borough') }} AS b
    ON SPLIT(t1.borough)[SAFE_OFFSET(0)] LIKE b.borough_name
WHERE t1.geo_type = 'CCD2023'
