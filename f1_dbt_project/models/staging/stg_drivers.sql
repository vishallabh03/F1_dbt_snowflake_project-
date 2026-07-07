WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_drivers') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER("DRIVER_ID") AS driver_id,
        "DRIVER_REF" AS driver_ref,
        TRY_TO_NUMBER("NUMBER") AS driver_number,
        "CODE" AS driver_code,
        "FORENAME" AS first_name,
        "SURNAME" AS last_name,
        CONCAT("FORENAME", ' ', "SURNAME") AS full_name,
        TRY_TO_DATE("DOB") AS date_of_birth,
        "NATIONALITY" AS nationality,
        "URL" AS url
    FROM source
)

SELECT *
FROM cleaned