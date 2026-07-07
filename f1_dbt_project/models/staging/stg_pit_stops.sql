WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_pit_stops') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(race_id) AS race_id,
        TRY_TO_NUMBER(driver_id) AS driver_id,
        TRY_TO_NUMBER(stop) AS stop_number,
        TRY_TO_NUMBER(lap) AS lap_number,
        time AS pit_stop_time,
        duration,
        TRY_TO_NUMBER(milliseconds) AS pit_stop_ms
    FROM source
)

SELECT *
FROM cleaned