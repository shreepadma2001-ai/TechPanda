#aggerigate function
create database Aggregate_Function;
use Aggregate_Function;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    city VARCHAR(30),
    joining_date DATE,
    email VARCHAR(100),
    mark int
);
Insert into employees values
(1, "Deva", "Sales", 20000.00, "Chennai", "2022-01-02", "deva08@gmail.com", 100),
(2, "Akshaya", "Production", 21000.00, "Manali", null, "Akshaya08@gmail.com", 99),
(3, "Uthra", "IT Filing", 18000.00, "Tambaram", "2020-02-14", "Uthra@gmail.com", 89),
(4, null, "Accounts", 10000.00, "Mumbai", "2023-11-20", "Hussna@gmail.com", 90),
(5, null, null, 15000.00, "Bangalore", "2025-01-19", "devi@gmail.com", 58);
select count(*) as table_count from employees;
select avg(salary) as AVG_Salary from employees;
select avg(mark) as AVG_Salary from employees where city="Mumbai";
select Max(mark) as Avg_Mark from employees;
select min(salary) as Avg_salary from employees;
select sum(mark) as Avg_Mark from employees;
#group by
select avg(salary) as AVG_Salary from employees where department="IT Filing";
select department, count(*) as AVG_Salary from employees group by department;
select department, min(mark) as AVG_Salary from employees group by department;
select department, max(salary) as AVG_Salary from employees group by department;
select department, sum(mark) as AVG_Salary from employees group by department;
#having clause
select avg(salary) as AVG_Salary from employees group by department having avg(salary)<21000;
select department, count(*) as AVG_Salary from employees group by department having count(*)>1;
select department, min(mark) as AVG_Salary from employees group by department having min(mark)<100;
select department, max(salary) as AVG_Salary from employees group by department having max(salary)<20000;
select department, sum(mark) as AVG_Salary from employees group by department having sum(mark)<100;