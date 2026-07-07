WITH source AS (
    SELECT *
    FROM {{ ref('stg_constructors') }}
),

final AS (
    SELECT DISTINCT
        constructor_id,
        constructor_ref,
        constructor_name,
        nationality,
    
    FROM source
)

SELECT *
FROM final