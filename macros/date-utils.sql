{% macro get_season(x)%}

    CASE when MONTH({{x}}) in (12,1,2)
        then 'WINTER'
        when MONTH({{x}}) in (3,4,5)
        then 'SPRING'
        when MONTH({{x}}) in (6,7,8)
        then 'Summer'
        else  'Autumn'
    END

{%endmacro%}

{%macro day_type(x)%}
CASE when dayname({{x}}) in ('Sat','Sun')
        then 'Weekend'
        else  'Businessday'
    END

{% endmacro%}