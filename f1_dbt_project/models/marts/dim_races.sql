WITH races AS (
    SELECT *
    FROM {{ ref('stg_races') }}
),

circuits AS (
    SELECT *
    FROM {{ ref('stg_circuits') }}
),

final AS (
    SELECT DISTINCT
        r.race_id,
        r.race_year,
        r.race_round,
        r.race_name,
        r.race_date,
        r.race_time,
        r.circuit_id,
        c.circuit_name,
        c.location,
        c.country,
    FROM races r
    LEFT JOIN circuits c
        ON r.circuit_id = c.circuit_id
)

SELECT *
FROM final