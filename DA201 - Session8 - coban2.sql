create database coban2;
use coban2;
create table employees(
employee_id int primary key,
full_name varchar(100),
department varchar(100) check (department in('Sales','IT','HR')),
salary decimal,
hire_date date
);
-- 1. Sử dụng COUNT
select count(*) as number_of_employees
from employees;
-- 2. Sử dụng SUM
select sum(salary) as total_monthly_salary
from employees;
-- 3. Sử dụng AVG
select avg(salary) as average_salary
from employees;
-- 4. Sử dụng MIN và MAX (với số)
select min(salary) as lowest_salary,max(salary) as highest_salary
from employees;
-- 5. Sử dụng MIN và MAX (với ngày tháng)
select min(hire_date) as earliest_hire_date
from employees;
-- Kết hợp với WHERE
select sum(salary) as it_department_salary
from employees
where department like 'IT';
