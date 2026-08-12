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
select count(a.child_id is null) COUNT, a.GENERATION
from (
    select c.parent_id, c.id, c.GENERATION, c2.id child_id
    from cte_table c
    left join cte_table c2
    on c.id = c2.parent_id
    where c2.id is null
) a
group by GENERATION
order by GENERATION
;