with u as (
    select user_id
    from user_info
    where year(joined) = '2021'
)
, o as (
    select year(a.sales_date) YEAR
        , month(a.sales_date) MONTH
        , count(distinct a.user_id) PURCHASED_USERS
    from online_sale a
    join u
    on a.user_id = u.user_id
    group by year(a.sales_date), month(a.sales_date)
)
select 
    YEAR
    , MONTH
    , PURCHASED_USERS
    , round(PURCHASED_USERS / (
            select count(*)
            from u
        )
        , 1) PUCHASED_RATIO
from o
order by year, month
;