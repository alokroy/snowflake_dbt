WITH CTE AS (
    SELECT STARTED_AT,
    DATE(STARTED_AT) as date_started_at,
    Hour(STARTED_AT) As hour_started_at,MONTH(STARTED_AT) As month_started_at,

    {{get_season('STARTED_AT')}}  As Station_of_year
    {{day_type('STARTED_AT')}}  As day_type,

    FROM DEMO.DEMO_SCHEMA.BIKE
    WHERE STARTED_AT IS NOT NULL
)

SELECT *
FROM CTE