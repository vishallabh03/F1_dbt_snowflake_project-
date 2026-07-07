WITH source AS (
    SELECT *
    FROM {{ ref('stg_circuits') }}
),

final AS (
    SELECT DISTINCT
        circuit_id,
        circuit_ref,
        circuit_name,
        location,
        country,
        latitude,
        longitude,
        altitude,
    FROM source
)

SELECT *
FROM final