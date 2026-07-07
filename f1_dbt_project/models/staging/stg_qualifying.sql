WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_qualifying') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(qualify_id) AS qualifying_id,
        TRY_TO_NUMBER(race_id) AS race_id,
        TRY_TO_NUMBER(driver_id) AS driver_id,
        TRY_TO_NUMBER(constructor_id) AS constructor_id,
        TRY_TO_NUMBER("NUMBER") AS car_number,
        TRY_TO_NUMBER(position) AS qualifying_position,
        q1,
        q2,
        q3
    FROM source
)

SELECT *
FROM cleaned