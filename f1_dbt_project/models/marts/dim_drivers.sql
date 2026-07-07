WITH source AS (
    SELECT *
    FROM {{ ref('stg_drivers') }}
),

final AS (
    SELECT DISTINCT
        driver_id,
        driver_ref,
        driver_number,
        driver_code,
        first_name,
        last_name,
        full_name,
        date_of_birth,
        nationality,
    FROM source
)

SELECT *
FROM final