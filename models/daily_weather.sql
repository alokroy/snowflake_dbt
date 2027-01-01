{{ config(materialized='view') }}

WITH daily_weather AS (

    SELECT 
    date(time) as daily_weather,
    weather,
    temp,
    pressure,
    humidity,
    clouds

    FROM {{ source('demo', 'weather') }}
    limit 10
),

daily_weather_agg AS (
    SELECT
    daily_weather,
    weather,
    Round(avg(temp),2) as avg_temp,
   Round(avg (pressure),2) as avg_pressure,
    Round(avg(humidity),2) as avg_humidity,
    Round(avg(clouds),2) as avg_clouds


    from daily_weather
    group by daily_weather, weather
    qualify row_number() over (Partition by daily_weather order by count(weather) desc)=1
)

SELECT *
FROM daily_weather_agg