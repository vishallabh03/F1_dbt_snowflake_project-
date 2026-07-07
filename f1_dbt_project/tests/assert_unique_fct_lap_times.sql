SELECT
    race_id,
    driver_id,
    lap_number,
    COUNT(*) AS row_count
FROM {{ ref('fct_lap_times') }}
GROUP BY
    race_id,
    driver_id,
    lap_number
HAVING COUNT(*) > 1