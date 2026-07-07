WITH qualifying AS (
    SELECT *
    FROM {{ ref('stg_qualifying') }}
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

final AS (
    SELECT
        q.qualifying_id,

        q.race_id,
        r.race_year,
        r.race_round,
        r.race_name,
        r.race_date,

        q.driver_id,
        d.full_name AS driver_name,
        d.nationality AS driver_nationality,

        q.constructor_id,
        c.constructor_name,
        c.nationality AS constructor_nationality,

        q.car_number,
        q.qualifying_position,
        q.q1,
        q.q2,
        q.q3

    FROM qualifying q

    LEFT JOIN races r
        ON q.race_id = r.race_id

    LEFT JOIN drivers d
        ON q.driver_id = d.driver_id

    LEFT JOIN constructors c
        ON q.constructor_id = c.constructor_id
)

SELECT *
FROM final