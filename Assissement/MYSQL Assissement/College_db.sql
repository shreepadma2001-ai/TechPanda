create database college_db;
use college_db;
create table students (student_id INT PRIMARY KEY,
student_name VARCHAR(50) NOT NULL,
course VARCHAR(30),
marks INT,
city VARCHAR(30),
email VARCHAR(100) UNIQUE,
admission_date DATE);
INSERT INTO students VALUES
(1, 'Arun', 'Python', 85, 'Chennai', 'arun@gmail.com',
'2023-06-10'),
(2, 'Priya', 'Data Science', 92, 'Bangalore',
'priya@gmail.com', '2023-07-15'),
(3, 'Kumar', 'Python', 65, 'Chennai', 'kumar@gmail.com',
'2022-08-20'),
(4, 'Divya', 'SQL', 78, 'Mumbai', 'divya@gmail.com',
'2023-06-25'),
(5, 'Ravi', 'Data Science', 55, 'Chennai',
'ravi@gmail.com', '2024-01-10'),
(6, 'Meena', 'SQL', 88, 'Bangalore', 'meena@gmail.com',
'2022-09-12'),
(7, 'Sanjay', 'Python', 95, 'Mumbai', 'sanjay@gmail.com',
'2024-02-18'),
(8, 'Kavya', 'Data Science', 72, 'Chennai',
'kavya@gmail.com', '2023-11-05');
select*from students;
select student_name as 'std_name', marks as 'std_marks' from students;
select distinct course as std_course from students;
Select*from students where marks>80;
Select*from students where marks between 60 and 90;
Select*from students where city='Chennai' and marks>70;
Select*from students where student_name like "%a";
Select*from students where course In ("Python", "SQl");
Select*from students where city Not In ("Chennai");
Select*from students where marks order by marks desc;
select count(*) as total_count from students;
select avg(marks) as AVG_marks from students;
select Max(marks) as Max_Marks from students;
select min(marks) as Min_Marks from students;
select course, count(*) as std_count from students group by course;
select course,avg(marks) as AVG_marks from students group by course having avg(marks)>75;