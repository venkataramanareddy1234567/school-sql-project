/* students scoring more than average */
select sname,marks
from student
where marks>(select avg(marks)from student);
/* students with maximum marks */
select sname,marks
from student
where marks=(select max(marks)from student);
/* courses with fee greater than average */
select course_name, fee
from courses
where fee>(select avg(fee)from courses);
/* students enrolled in the most expensive course */
select s.sname,c.course_name,c.fee
from student s
join courses c on s.course_id=c.course_id
where c.fee=(select max(fee)from courses);
/* students taught by faculty with experience greater than 8 years */
select distinct s.sname
from student s
join faculty f on s.course_id=f.course_id
where f.experience > 8;
