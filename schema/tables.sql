create database school;
use school;
 create table Student(sid int primary key,
 sname varchar(20), class varchar(10),gender varchar(3),marks decimal(8,2),subjects varchar(20));
alter table Student 
add column course_id int;


insert into Student (sid, sname, class, gender, marks, subjects, course_id) values
(1, 'Rahul Kumar', '10A', 'M', 88.5, 'Maths', 101),
(2, 'Sneha Reddy', '10B', 'F', 92.0, 'Science', 102),
(3, 'Kiran Kumar', '9A', 'M', 76.5, 'English', 103),
(4, 'Pavani Rao', '9B', 'F', 84.0, 'Telugu', 104),
(5, 'Arjun Mehta', '8A', 'M', 67.5, 'Social', 105),
(6, 'Lavanya Devi', '8B', 'F', 95.0, 'Maths', 101),
(7, 'Vikram Singh', '10A', 'M', 72.0, 'Science', 102),
(8, 'Ayesha Khan', '9C', 'F', 89.5, 'English', 103),
(9, 'Rohan Das', '8C', 'M', 78.0, 'Social', 105),
(10, 'Meera Joshi', '7A', 'F', 81.0, 'Maths', 101);

create table courses(
    course_id int primary key,
    course_name VARCHAR(50),
    duration VARCHAR(20),
    fee DECIMAL(10,2)
);
insert into Courses (course_id, course_name, duration, fee) values
(101, 'Mathematics', '3 Months', 5000),
(102, 'Science', '3 Months', 5500),
(103, 'English', '2 Months', 4000),
(104, 'Telugu', '2 Months', 3500),
(105, 'Social Studies', '3 Months', 4500);

create table Faculty (
    faculty_id int primary key,
    faculty_name varchar(40),
    subject varchar(30),
    experience int,
    course_id int
);

insert into Faculty (faculty_id, faculty_name, subject, experience, course_id) values
(1, 'Raghav Sharma', 'Mathematics', 8, 101),
(2, 'Anita Verma', 'Science', 6, 102),
(3, 'Sandeep Kumar', 'English', 10, 103),
(4, 'Lakshmi Rao', 'Telugu', 12, 104),
(5, 'Manoj Reddy', 'Social Studies', 5, 105),
(6, 'Priya Joshi', 'Mathematics', 7, 101),
(7, 'Harish Varma', 'Science', 9, 102),
(8, 'Rekha Gupta', 'English', 4, 103),
(9, 'Arvind Rao', 'Social Studies', 11, 105),
(10, 'Divya Shree', 'Mathematics', 3, 101);



