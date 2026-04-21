SELECT
    t2.borough_name,
    EXTRACT(HOUR FROM t1.request_timestamp) AS traffic_hour,
    AVG(t1.volume) AS average_hourly_traffic_volume,
    COUNT(DISTINCT t1.segment_id) AS segments_in_analysis
FROM
    {{ ref('Traffic_Snapshot') }} AS t1
INNER JOIN
    {{ ref('Borough') }} AS t2
    ON t1.borough_code = t2.borough_code
WHERE
    t1.volume IS NOT NULL
    AND t1.request_timestamp IS NOT NULL
GROUP BY 1, 2
ORDER BY 1, 3 DESC