WITH source AS (
    SELECT *
    FROM {{ ref('stg_status') }}
),

final AS (
    SELECT DISTINCT
        status_id,
        status
    FROM source
)

SELECT *
FROM final