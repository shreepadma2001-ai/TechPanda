create database Filtering_Data_Sorting;
Use Filtering_Data_Sorting;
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
#Where Clause
Select*from employees where salary=20000;
Select*from employees where salary>=20000;
Select*from employees where salary!=20000;
Select*from employees where salary<=20000;
Select*from employees where salary<>20000;
Select*from employees where salary<20000;
Select*from employees where salary>20000;
#Logical Oprator
Select*from employees where salary=20000 and city="Chennai";
Select*from employees where salary=21000 or city="Mumbai";
Select*from employees where not salary=20000;
#Between Opreator
Select*from employees where mark between 89 and 90;
drop table employees;
# In operator
Select*from employees where department In ("Production", "IT Filing");
# Not In Operator
Select*from employees where department Not In ("Production", "IT Filing");
#Like
Select*from employees where emp_name like "%a"; #ending name Like
Select*from employees where emp_name like "D%"; #Strating name Like
Select*from employees where emp_name like "__a"; #wildcard name
Select*from employees where emp_name like "_a"; #Wildcard name
Select*from employees where emp_name like "____"; #wildcard name
Select*from employees where emp_name like "__v%"; #ending name Like and wildcard
#is Null
Select*from employees where emp_name is null;
#Not Null
Select*from employees where emp_name is not null;
#Sorting
Select*from employees order by emp_name; # asc alias order by
Select*from employees order by emp_name asc;
Select*from employees order by emp_name desc;
#Where and oredr by
Select*from employees where department="Production" order by Mark desc;