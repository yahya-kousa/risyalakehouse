SELECT DISTINCT
    t1.geo_id AS cd_geo_id,
    t1.geo_name AS cd_name,
    b.borough_code,
    t1._data_source,
    CURRENT_TIMESTAMP() AS _load_time
FROM {{ ref('demographics') }} AS t1
INNER JOIN {{ ref('Borough') }} AS b
    ON t1.borough = b.borough_name
WHERE
    t1.geo_type = 'CDTA2020'
    AND t1.orig_order IS NOT NULL

