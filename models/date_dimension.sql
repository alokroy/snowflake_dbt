WITH CTE AS (
    SELECT STARTED_AT,
    DATE(STARTED_AT) as date_started_at,
    Hour(STARTED_AT) As hour_started_at,

    CASE when dayname(STARTED_AT) in ('Sat','Sun')
        then 'Weekend'
        else  'Businessday'
    END As day_type,

    CASE when MONTH(STARTED_AT) in (12,1,2)
        then 'WINTER'
        when MONTH(STARTED_AT) in (3,4,5)
        then 'SPRING'
        when MONTH(STARTED_AT) in (6,7,8)
        then 'Summer'
        else  'Autumn'
    END As Station_of_year


    FROM DEMO.DEMO_SCHEMA.BIKE
    WHERE STARTED_AT IS NOT NULL
)

SELECT *
FROM CTE