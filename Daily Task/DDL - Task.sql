#Create Databases
Create Database Employees_Salary;
use Employees_Salary;
#DDL
Create Table Staff (Emp_Name char(20), Emp_ID Int, Age Int, Salary Decimal(10.2), Dept_ID Int);
Alter Table Staff add Email_id varchar(30);
alter Table Staff modify Email_id varchar(20);
Alter Table Staff rename column Age to Emp_Age;
Truncate Table Staff;
Select*From Staff;
#DML
insert into Staff Values ("Akshaya",100,20,25000.00,01,"shreepadma@gmail.com"), ("Uthra", 101, 19, 20000.00, 02, "Uthra01@gmail.com"), ("Priya", 102, 19, 15000.00, 03, "Priya023@gmail.com");
Update Staff set Emp_Age=18 where Emp_ID=100;
Delete from Staff where Dept_ID=03;
Select* from Staff;
#DQL
Select Emp_Name from Staff;