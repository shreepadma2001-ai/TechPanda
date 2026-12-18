create database company_db;
use company_db;
create table employees (emp_id int,
emp_name varchar(50),
department varchar(50),
salary decimal(10.2),
city varchar(30),
joining_date date);
INSERT INTO employees VALUES
(1, 'Arun', 'IT', 45000, 'Chennai', '2023-01-15'),
(2, 'Priya', 'HR', 35000, 'Bangalore', '2022-06-20'),
(3, 'Kumar', 'IT', 60000, 'Chennai', '2021-03-10'),
(4, 'Divya', 'Finance', 50000, 'Mumbai', '2023-08-12'),
(5, 'Ravi', 'HR', 30000, 'Chennai', '2024-02-18'),
(6, 'Meena', 'Finance', 55000, 'Bangalore', '2022-11-25'),
(7, 'Sanjay', 'IT', 70000, 'Mumbai', '2020-05-14'),
(8, 'Kavya', 'Sales', 40000, 'Chennai', '2024-01-05');
select*from employees;
select emp_name as 'E_name', salary as 'E_Salary' from employees;
select distinct department as Dept from employees;
Select*from employees where salary>40000;
Select*from employees where salary>45000 and department="IT";
Select*from employees where city In ("Chennai", "Bangalore", "Mumbai");
Select*from employees where emp_name like "A%";
Select*from employees where salary between 30000 and 60000;
Select*from employees order by salary desc;
select count(*) as Total_Count from employees;
select sum(salary) as Total_salary from employees;
select Max(salary) as Max_salary from employees;
select min(salary) as Min_salary from employees;
select avg(salary) as Avg_salary from employees;
select department, count(*) as Employee_count from employees group by department;
select department,avg(salary) as AVG_Salary from employees group by department having avg(salary)>40000;
Select upper(emp_name) as E_name from employees;
select length(emp_name) as E_name from employees;
select current_date(), current_timestamp();
select emp_id, datediff(current_date, joining_date) as Days_worked from employees;