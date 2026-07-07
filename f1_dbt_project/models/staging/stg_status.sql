WITH source AS (
    SELECT *
    FROM {{ source('raw', 'raw_status') }}
),

cleaned AS (
    SELECT
        TRY_TO_NUMBER(status_id) AS status_id,
        status
    FROM source
)

SELECT * FROM cleaned