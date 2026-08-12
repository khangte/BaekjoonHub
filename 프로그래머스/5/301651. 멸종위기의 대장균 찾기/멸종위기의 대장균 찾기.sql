with recursive cte_table as (
    select parent_id, id, 1 as GENERATION
    from ecoli_data
    where parent_id is null
    
    union all
    
    select e.parent_id, e.id, c.GENERATION + 1
    from ecoli_data e
    join cte_table c 
    on e.parent_id = c.id 
)
select 
    count(*) COUNT
    , GENERATION
from cte_table c
where not exists (
    select 1
    from ecoli_data e
    where e.parent_id = c.id
)
group by GENERATION
order by GENERATION
;