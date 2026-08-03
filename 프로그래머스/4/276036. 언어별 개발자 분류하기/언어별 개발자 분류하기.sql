select
    case
        when sum(s.category='Front End') > 0 and sum(s.name='Python') > 0 then 'A'
        when sum(s.name='C#') > 0 then 'B'
        when sum(s.category='Front End') > 0 then 'C'
    end GRADE
    , d.ID
    , d.EMAIL
from developers d
join skillcodes s
on (d.skill_code & s.code) = s.code
group by d.id
having grade is not null
order by grade, id
;