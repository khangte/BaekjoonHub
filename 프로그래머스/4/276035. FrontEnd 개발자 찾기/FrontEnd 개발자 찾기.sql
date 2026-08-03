select distinct d.id ID, d.email EMAIL, d.first_name FIRST_NAME, d.last_name LAST_NAME
from skillcodes s
join developers d
on (d.skill_code & s.code) = s.code
where s.category='Front End'
order by ID asc
;