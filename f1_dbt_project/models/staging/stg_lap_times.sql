WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_lap_times') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(race_id) AS race_id,
        TRY_TO_NUMBER(driver_id) AS driver_id,
        TRY_TO_NUMBER(lap) AS lap_number,
        TRY_TO_NUMBER(position) AS lap_position,
        time AS lap_time,
        TRY_TO_NUMBER(milliseconds) AS lap_ms
    FROM source
)

SELECT *
FROM cleaned