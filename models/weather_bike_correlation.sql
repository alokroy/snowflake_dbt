--{{ config(materialized='view') }}
with CTE AS (
    SELECT
    t.*,
    w.*
    from {{ ref('trip_fact') }} t
    left join {{ ref('daily_weather') }} w
    on t.TRIP_DATE=w.daily_weather
)

SELECT * from cte