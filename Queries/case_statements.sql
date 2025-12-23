/* student performance category */
select sname,marks,
case
when marks >= 85 then 'excellent'
when marks >= 70 then 'good'
else 'needs improvement'
end as performance
from student;
