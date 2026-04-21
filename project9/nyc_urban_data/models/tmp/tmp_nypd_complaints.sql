SELECT
    CAST(station_id AS STRING) AS canonical_id,
    station_name AS content,
    'Canonical' AS source_type
FROM
    {{ ref('Transit_Station') }}
UNION DISTINCT
SELECT
    NULL AS canonical_id,
    t1.station_name AS content,
    'Crime' AS source_type
FROM
    {{ ref('nypd_complaints_historic') }} AS t1
WHERE
    t1.station_name IS NOT NULL
GROUP BY 2