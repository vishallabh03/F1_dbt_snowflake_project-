WITH results AS (
    SELECT *
    FROM {{ ref('stg_results') }}
),

races AS (
    SELECT *
    FROM {{ ref('dim_races') }}
),

drivers AS (
    SELECT *
    FROM {{ ref('dim_drivers') }}
),

constructors AS (
    SELECT *
    FROM {{ ref('dim_constructors') }}
),

status AS (
    SELECT *
    FROM {{ ref('dim_status') }}
),

pit_stop_summary AS (
    SELECT
        race_id,
        driver_id,
        COUNT(*) AS pit_stop_count,
        SUM(pit_stop_ms) AS total_pit_stop_ms,
        AVG(pit_stop_ms) AS avg_pit_stop_ms
    FROM {{ ref('stg_pit_stops') }}
    GROUP BY
        race_id,
        driver_id
),

final AS (
    SELECT
        r.result_id,

        r.race_id,
        race.race_year,
        race.race_round,
        race.race_name,
        race.race_date,

        r.driver_id,
        d.full_name AS driver_name,
        d.nationality AS driver_nationality,

        r.constructor_id,
        c.constructor_name,
        c.nationality AS constructor_nationality,

        r.car_number,
        r.grid_position,
        r.finish_position,
        r.position_text,
        r.position_order,

        r.points,
        r.laps_completed,
        r.result_time,
        r.result_ms,

        r.fastest_lap,
        r.fastest_lap_rank,
        r.fastest_lap_time,
        r.fastest_lap_speed,

        r.status_id,
        s.status,

        COALESCE(ps.pit_stop_count, 0) AS pit_stop_count,
        ps.total_pit_stop_ms,
        ps.avg_pit_stop_ms

    FROM results r

    LEFT JOIN races race
        ON r.race_id = race.race_id

    LEFT JOIN drivers d
        ON r.driver_id = d.driver_id

    LEFT JOIN constructors c
        ON r.constructor_id = c.constructor_id

    LEFT JOIN status s
        ON r.status_id = s.status_id

    LEFT JOIN pit_stop_summary ps
        ON r.race_id = ps.race_id
        AND r.driver_id = ps.driver_id
)

SELECT *
FROM final