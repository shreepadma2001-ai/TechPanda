create database Aggeregate_Function;
use Aggeregate_Function;
create table student (Std_Id int, Std_Name varchar(20), Std_Age int, Std_Mark int, Ph_No bigint);
insert into student values (01, "Deva", 20, 99, 7356932),
(02, "Akshaya", 22, 98, 856532),
(03, "Uthra", 20, 97, 7358692),
(04, "Hussna", 19, 87, 8569783),
(05, "Hassim", 18, 90, 9954783);
alter table student rename column Std_Age to Age;
update student set Age=19 where Std_Id=03;
delete from student where Std_Id=04;
drop table student;
select*from student;