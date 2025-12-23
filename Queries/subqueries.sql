/* students with course name */
select s.sname,c.course_name
from student s
join courses c on s.course_id=c.course_id;
/* students with course duration and fee */
select s.sname,s.gender,c.course_name,c.duration,c.fee
from student s
join courses c on s.course_id=c.course_id;
/* faculty and the courses they teach */
select f.faculty_name,c.course_name
from faculty f
join courses c on f.course_id=c.course_id;
/* students taught by mathematics faculty */
select s.sname,f.faculty_name
from student s
join faculty f on s.course_id=f.course_id
where lower(f.subject)='mathematics';
/* course-wise student count */
select c.course_name,count(s.sid) as total_students
from courses c
join student s on c.course_id=s.course_id
group by c.course_name;
