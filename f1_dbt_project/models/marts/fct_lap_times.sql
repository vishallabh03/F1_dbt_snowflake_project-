WITH lap_times AS (
    SELECT *
    FROM {{ ref('stg_lap_times') }}
),

races AS (
    SELECT *
    FROM {{ ref('dim_races') }}
),

drivers AS (
    SELECT *
    FROM {{ ref('dim_drivers') }}
),

final AS (
    SELECT
        l.race_id,
        r.race_year,
        r.race_round,
        r.race_name,
        r.race_date,
        r.circuit_name,
        r.country AS circuit_country,

        l.driver_id,
        d.full_name AS driver_name,
        d.nationality AS driver_nationality,

        l.lap_number,
        l.lap_position,
        l.lap_time,
        l.lap_ms

    FROM lap_times l

    LEFT JOIN races r
        ON l.race_id = r.race_id

    LEFT JOIN drivers d
        ON l.driver_id = d.driver_id
)

SELECT *
FROM final