/* total students */
select count(*) as total_students
from student;
/* average marks */
select avg(marks) as avg_marks
from student;
/* maximum and minimum marks */
select max(marks) as max_marks,
min(marks) as min_marks
from student;
/* students per class */
select class,count(*) as total_students
from student
group by class;
/* students per subject */
select subjects,count(*) as total_students
from student
group by subjects;
/* average marks per subject */
select subjects,round(avg(marks), 2) as avg_marks
from student
group by subjects;
/* classes with more than 1 student */
select class
from student
group by class
having count(*) > 1;
