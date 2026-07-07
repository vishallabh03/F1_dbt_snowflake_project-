WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_races') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(race_id) AS race_id,
        TRY_TO_NUMBER(year) AS race_year,
        TRY_TO_NUMBER(round) AS race_round,
        TRY_TO_NUMBER(circuit_id) AS circuit_id,
        name AS race_name,
        TRY_TO_DATE(date) AS race_date,
        TRY_TO_TIME(time) AS race_time,
        url
    FROM source
)

SELECT *
FROM cleaned