WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_constructors') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(constructor_id) AS constructor_id,
        constructor_ref,
        name AS constructor_name,
        nationality,
     
    FROM source
)

SELECT * FROM cleaned


