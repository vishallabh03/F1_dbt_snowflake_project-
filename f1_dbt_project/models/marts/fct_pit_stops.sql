WITH pit_stops AS (
    SELECT *
    FROM {{ ref('stg_pit_stops') }}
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
        CONCAT(
            p.race_id,
            '-',
            p.driver_id,
            '-',
            p.stop_number
        ) AS pit_stop_id,

        p.race_id,
        r.race_year,
        r.race_round,
        r.race_name,
        r.race_date,

        p.driver_id,
        d.full_name AS driver_name,
        d.nationality AS driver_nationality,

        p.stop_number,
        p.lap_number,
        p.pit_stop_time,
        p.duration,
        p.pit_stop_ms

    FROM pit_stops p

    LEFT JOIN races r
        ON p.race_id = r.race_id

    LEFT JOIN drivers d
        ON p.driver_id = d.driver_id
)

SELECT *
FROM final