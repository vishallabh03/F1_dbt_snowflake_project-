WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_constructor_standings') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(constructor_standings_id) AS constructor_standings_id,
        TRY_TO_NUMBER(race_id) AS race_id,
        TRY_TO_NUMBER(constructor_id) AS constructor_id,
        TRY_TO_NUMBER(points) AS points,
        TRY_TO_NUMBER(position) AS position,
        position_text,
        TRY_TO_NUMBER(wins) AS wins
    FROM source
)

SELECT *
FROM cleaned