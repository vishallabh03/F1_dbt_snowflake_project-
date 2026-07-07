WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_circuits') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(circuit_id) AS circuit_id,
        circuit_ref,
        name AS circuit_name,
        location,
        country,
        TRY_TO_DOUBLE(lat) AS latitude,
        TRY_TO_DOUBLE(lng) AS longitude,
        TRY_TO_NUMBER(alt) AS altitude,
    
    FROM source
)

SELECT * FROM cleaned


