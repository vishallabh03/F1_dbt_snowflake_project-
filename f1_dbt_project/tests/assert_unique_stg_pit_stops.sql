SELECT
    race_id,
    driver_id,
    stop_number,
    COUNT(*) AS row_count
FROM {{ ref('stg_pit_stops') }}
GROUP BY
    race_id,
    driver_id,
    stop_number
HAVING COUNT(*) > 1