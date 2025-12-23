 /*view all students*/
select * from student;
/*student name, class, marks*/
select sname,class,marks from student;
/*students scoring more than 80*/
select sname,marks
from student
where marks>80;
/*female students*/
select sname,gender
from student
where gender='f';
/*students studying maths*/
select sname,subjects
from student
where subjects='maths';
/*students in class 10a*/
select sname,class
from student
where class='10a';
/*marks between 70 and 90*/
select sname,marks
from student
where marks between 70 and 90;
/*names starting with a*/
select sname
from student
where sname like 'a%';

