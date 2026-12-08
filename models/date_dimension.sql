WITH CTE as (
    select 
    TO_TIMESTAMP(started_at) as started_at,
    DATE(TO_TIMESTAMP(started_at)) as date_started_at,
    HOUR(TO_TIMESTAMP(started_at)) as hour_started_at,
    CASE
    WHEN DAYNAME(TO_TIMESTAMP(started_at)) in ('Sat', 'Sun') THEN 'WEEKEND'
    ELSE 'BUSINESSDAY' 
    END as day_type,
    CASE 
    WHEN MONTH(TO_TIMESTAMP(started_at)) in (12,1,2) THEN 'WINTER'
    WHEN MONTH(TO_TIMESTAMP(started_at)) in (3,4,5) THEN 'SPRING'
    WHEN MONTH(TO_TIMESTAMP(started_at)) in (6,7,8) THEN 'SUMMER' 
    ELSE 'AUTUMN' 
    END as season from 
    {{ source('demo', 'bike') }}

)

select * from cte