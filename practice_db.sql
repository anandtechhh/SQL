CREATE DATABASE practice_db;
USE practice_db;

CREATE TABLE employees (
    id INT,
    name VARCHAR(100),
    age INT,
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

INSERT INTO employees(id,name,age,department,salary,city) VALUES
(1, 'Anand', 22, 'IT', 30000, 'Pune'),
(2, 'Rahul', 25, 'HR', 25000, 'Mumbai'),
(3, 'Sneha', 28, 'Finance', 40000, 'Delhi'),
(4, 'Amit', 30, 'IT', 50000, 'Pune'),
(5, 'Neha', 24, 'HR', 27000, 'Nagpur'),
(6, 'Rohit', 29, 'IT', 45000, 'Mumbai'),
(7, 'Priya', 26, 'Finance', 38000, 'Delhi'),
(8, 'Karan', 31, 'IT', 52000, 'Pune'),
(9, 'Pooja', 27, 'HR', 26000, 'Nagpur'),
(10, 'Vikas', 35, 'Finance', 60000, 'Mumbai');


-- 🔹 Basic SELECT
-- 1 Show all employees 
select * from employees;

-- 2 Show only names and salaries
select name, salary from employees;

-- 3 Show all employees from IT department
select * from employees where department="IT";

-- 4 Show employees from Pune
select * from employees where city="pune";
-- 5 Show employees whose age is greater than 25
select * from employees where age>25;


-- 🔹 Operators (<, >, <=, >=, !=, <>)

-- 6 Employees with salary > 40000
select * from employees where salary> 40000;

-- 7 Employees with salary < 30000
select * from employees where salary< 30000;

-- 8 Employees with age >= 30
select * from employees where age >=30;

-- 9 Employees with age <= 25
select * from employees where age<=25;

-- 10 Employees where department != 'IT'
select * from employees where department !="IT";

-- 11 Employees where city <> 'Mumbai'
select * from employees where city <>"mumbai";

-- 🔹 AND / OR
-- 12 Employees from IT AND salary > 40000
select * from employees where department="it" and salary >40000;

-- 13 Employees from HR AND city = 'Nagpur'
select * from employees where department="hr" and city="nagpur";

-- 14 Employees from Finance OR salary greater than 50000
select * from employees where department="finance" or salary>50000;

-- 15 Employees from Pune OR Mumbai
select * from employees where city="pune" or city="mumbai";

-- 16 Employees age is greater than 25 AND salary is less than 50000
select * from employees where age>25 and salary<50000;

-- 🔹 NOT
-- 17 Employees NOT from IT
select * from employees where department not in("it");

-- 18 Employees NOT from Pune
select * from employees where city not in("pune");

-- 19 Employees NOT having salary > 40000
select * from employees where salary <=40000;

-- 🔹 IN / NOT IN
-- 20 Employees from cities IN ('Pune', 'Mumbai')
select * from employees where city in('Pune', 'Mumbai');

-- 21 Employees from cities NOT IN ('Delhi', 'Nagpur')
select * from employees where city not in('Pune', 'Mumbai');

-- 22 Employees in departments IN ('IT', 'HR')
select * from employees where department in('IT', 'HR');

-- 23 Employees NOT IN department 'Finance'
select * from employees where department not in("Finance");

-- 🔹 COUNT
-- 24 Count total employees
select count(*) from employees;

-- 25 Count employees in IT department
select count(*) from employees where department="IT";

-- 26 Count employees from Pune
select count(*) from employees where city="pune";

-- 🔹 DISTINCT
-- 27 Show DISTINCT departments
select distinct(department) from employees ;

-- 28 Show DISTINCT cities
select distinct(city) from employees ;


-- 🔹 Alias + Column Selection Practice
-- 29 Show employee name and salary
-- Rename:
-- name → Employee_Name
-- salary → Monthly_Salary
select name as Employee_name,salary as Monthly_salary from employees;

-- 30 Show name, department and city
-- Rename:
-- department → Dept
-- city → Location
select name,department as dept,city as location from employees;

-- 31 Show name and age
-- Rename:
-- age → Employee_Age
-- Show only employees whose age is greater than 25
select name,age as Employee_age from employees where age>25;

-- 32 Show name and salary
-- Rename:
-- salary → High_Salary
-- Show only employees with salary greater than 40000
select name,salary from employees where salary> 40000;

-- 33 Show name, department and salary
-- Rename:
-- name → Emp_Name
-- department → Dept_Name
-- Show only employees from IT department
select name as Emp_name,department as Dept_name,salary from employees where department="IT";

-- 🔹 Mixed (Real Practice)
-- 34 Employees from IT AND city IN ('Pune', 'Mumbai') AND salary > 40000
select * from employees where department="it" and city in("pune","mumbai") and salary>40000;

-- 35 Employees NOT IN ('HR') AND salary >= 30000 AND city <> 'Delhi'
select * from employees where department not in("hr") and salary >=30000 and city<> "delhi";