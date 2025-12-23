SHOW DATABASES;
use school;
select * from courses; 
select * from faculty;
select * from student;
select sname,class,marks from student;
select sname,marks from student where marks >80;
select sname, gender from student where gender = "F";
select sname,subjects from student where subjects ="Maths";
select sname,class from student where class="10A";
select sname,marks from student where marks between 70 and 90;
select sname from student where sname like 'A%';
select distinct subject from faculty ;
select count(sid) from student;
select avg(marks) from student;
select max(marks)from student;
select min(marks) from student;
select class,count(*) total_students
from student
group by class;
select subjects,count(*) total_subjects
from student
group by subjects;
select subjects,avg(marks) subject_wise
from student 
group by subjects;
select course_id,count(*) each_course
from student
group by course_id;
select marks,count(*),avg(marks) above_avg
from student
group by marks;
select class,max(marks) maximum_marks
from student
group by class;
/*Display all records from the Student table.*/
select * from student;
/*Show only sname, class, and marks of all students.*/
select sname,class,marks from student;
/*List students who scored more than 80 marks.*/
select sname ,marks from student where marks >='80';
/*Display students belonging to class 10A.*/
select sname ,class from student where class ='10A';
/*Find students whose subject is Maths.*/
select sname,subjects from  student where subjects='Maths';
/*Show distinct classes from the Student table.*/
select distinct class from student ;
/*Display students ordered by marks (highest first).*/
select sname,marks
from student
order by marks desc limit 1;
/*Count total number of students.*/
select count(sname)
from student;
/*Find minimum and maximum marks.*/
select marks
from student
where marks = (select min(marks) from student) 
       or marks= (select max(marks) from student);
/*Show students whose names start with ‘A’.*/
select sname from student where sname like 'A%';
/*Find average marks of all students.*/
select avg(marks) from student;
/*Find average marks per class.*/
select class,round(avg(marks)) from student
group by class;
/*Count number of students in each class.*/
select class,count(*) from student group by class;
/*Count number of students in each subject.*/
select subjects,count(*) from student group by subjects;
/*Find total students enrolled in each course.*/
select course_id,count(sid)
from student
group by course_id;
/*Count students per subject*/
select subjects,count(sid)
from student
group by subjects;
/*Find average marks per class*/
select class,round(avg(marks))
from student
group by class;
/*Show classes having more than 1 student (HAVING)*/
select class from student
group by class
having count(*) >1; 
/*Show classes having less than 2 student (HAVING)*/
select class from student
group by class
having count(*) <2;
/*Find highest marks per subject.*/
select subjects,round(max(marks))
from student
group by subjects;
/*Find lowest marks per course.*/
select course_id,round(min(marks))
from student
group by course_id;
/*how subjects with average marks above 80.*/
select subjects,avg(marks)
from  student
group by subjects
having avg(marks)>80;
/*Count male and female students.*/
select count(gender)
from student
where gender= 'M' or gender='F'
group by gender
having count(gender);
/*Display students with their course name.*/
select s.sname,c.course_name
from student s
join courses c
ON s.course_id =c.course_id;
/*Display students with their course duration.*/
select s.sname ,c.duration
from student s
join courses c 
on s.course_id =c.course_id;
/*Display students with their course duration and fee.*/
select s.sname,s.gender ,c.duration,c.fee
from student s
join courses c 
on s.course_id =c.course_id;
/*Display students with their course ,name ,duration and fee .*/
select s.sname,s.gender,c.course_name ,c.duration,c.fee
from student s 
join courses c  
on s.course_id =c.course_id;
/*List students taught in Mathematics course.*/
select s.sname,f.faculty_name,f.subject
from student s
inner join faculty f 
on  s.course_id =f.course_id
where f.subject ='Mathematics';
/*Display faculty name and the course they teach*/
select f.faculty_name,c.course_name
from faculty f 
join courses c 
on f.course_id =c. course_id;
/*Display student name, subject, and course fee*/
select s.sname,s.subjects,c.fee
from student s
left join courses c
on  s.course_id =c.course_id;
/*Display course name and number of students enrolled*/
select c.course_name,count(s.sid) total_enroll_std
from courses c 
join student s 
on c.course_id =s.course_id
group by c.course_name;
/*Show students taught by faculty with experience > 8 years*/
select   s.sname,f.faculty_name,f.experience
from student s
inner join faculty f 
on s.course_id=f.course_id
where experience >8;
/*List courses that have no students enrolled.*/
select c.course_name
from courses c 
 left join student s
on c.course_id= s.course_id
where c.course_id is null;
/*Find students who scored more than average marks.*/
select marks from student
where marks>(select avg(marks) from student);
/*Display student(s) who got maximum marks.*/
select marks from student
where marks =(select max(marks) from student);

/*Find courses with fee greater than average fee.*/
select course_name,avg(fee) avg_fee
from courses
where fee >(select avg(fee) from courses)
group by course_name;
/*List faculty having maximum experience.*/
select faculty_name,experience from faculty
where experience =(select max(experience) from faculty);
/*Show students enrolled in the most expensive course.*/
select s.sname,c.course_name,c.fee
from student s
join courses c
on s.course_id=c.course_id
where c.fee =(select max(fee) from courses);
/*Find students who scored more than average marks.*/
select sname,marks 
from student
where marks>(select avg(marks) from student);
/*Find students enrolled in the most expensive course.*/
select course_name,fee
from courses
where fee =(select max(fee) from courses);

/*Find faculty with maximum experience.*/
select faculty_name,experience
from faculty
where experience =(select max(experience) from faculty);
/*Find students who are in courses taught by faculty with experience > 8 years.*/
select distinct s.sname
from student s
join faculty f on s.course_id = f.course_id
where f.experience > 8;

select s.sname, c.course_id
from student s
join courses c on s.course_id = c.course_id;
/*Find courses that have more students than average*/
select course_id
from student
group by course_id having count(*) >(select avg(student_count) 
from (select count(*) as student_count) student group by course_id);
/*I first calculated the number of students per course, then compared each course count with the average using a subquery in HAVING.”*/
/*Display faculty who teach courses with fee > 4500*/
select f.faculty_name,c.course_name,c.fee
from faculty f 
join courses c 
on f.course_id=c.course_id
where c.fee>4500;
/*Find students whose marks are less than class average*/
select sname,class,marks
from student 
where marks>(select avg(marks) from student);
/*Show subject with highest average marks*/
select subjects,max(marks),avg(marks) high_marks
from student
group by subjects
order by avg(marks) limit 1;
/*Display students enrolled in courses taught by experienced faculty (>8 yrs)*/
select distinct s.sname,f.faculty_name,f.experience
from student s
inner join faculty f 
on s.course_id=f.course_id
where experience >8;
use school;
use student;
/*Top 3 students*/
select sname, marks
from student
order by marks desc limit 3;
/*Course-wise student count*/
select c.course_name, count(s.sid) total_students
from student s
join courses c on s.course_id = c.course_id
group by c.course_name;
/*-- Faculty with more than 7 years experience*/
select faculty_name, experience
from faculty
where experience > 7;
/*Student performance category*/
select sname, marks,
case
  when marks >=85 then 'Excellent'
  when marks >=70 then'Good'
  else 'Needs Improvement'
end as performance
from student;


