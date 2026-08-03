select distinct 
    d.ID
    , d.EMAIL
    , d.FIRST_NAME
    , d.LAST_NAME
from 
    skillcodes s
join 
    developers d
on 
    (d.skill_code & s.code) = s.code
where 
    s.category='Front End'
order by 
    ID asc
;