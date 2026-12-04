Use hr;

### 1. Write a query to display all columns from the regions table.

Select * from regions;

### 2. Retrieve the first_name, last_name, and salary of all employees.

select first_name,last_name,salary from employees;

### 3. Display the unique job_id values available in the employees table to see the different types of jobs.

select distinct job_id from jobs;

### 4. List all employees from the employees table who work in department 60.

select * from employees
where department_id = 60;

### 5. Find all countries in the countries table that belong to region 3.

select * from countries
where region_id=3;

### 6. Display the first_name and last_name of employees who earn a salary greater than $10,000.

Select first_name,last_name,salary
from employees
where salary > 10000;

### 7. Retrieve all details of employees whose last_name starts with the letter 'K';.

Select * from employees
where last_name like 'K%';

### 8. List the first_name and hire_date of employees hired between January 1, 1995, and December 31, 1997.

select first_name,hire_date from employees
where hire_date between '1995-1-1' and '1997-12-31';

### 9. Find all locations in the locations table where the state_province is NULL.

select * from locations
where state_province is null;

### 10. Display the first_name and salary of employees who are either 'Programmers' (IT_PROG) or 'Sales Representatives' (SA_REP).

select first_name,salary from employees
where job_id in ('IT_PROG','SA_REO');

### 11. Show the first_name and salary of all employees, sorted by salary in descending order.

select first_name,salary from employees
order by salary desc;

### 12. Find the total number of employees currently working in the company.

select count(distinct employee_id) as no_of_employees
from employees;

### 13. Calculate the average salary of all employees in the employees table.

select avg(salary) as average_salary
from employees;

### 14. Find the highest (MAX) and lowest (MIN) salary offered across all job roles.

select max(salary) as highest_salary,min(salary) as lowest_salary
from employees;

### 15. Calculate the total salary (SUM) spent on employees in department 50.

Select Sum(salary) as total_salary
from employees
where department = 50;

### 16. Display the number of employees in each department.

select department_id,count(distinct employee_id) as no_of_employees
from employees
group by department_id;

### 17. List the job_id and the average salary for each job, but only for those jobs where the average salary is above $8,000.

select job_id,avg(salary) as avg_salary
from employees
group by job_id
having avg_salary > 8000;

### 18. Display the first_name of employees concatenated with their last_name (separated by a space) and rename the column as 'Full Name';.

select concat(first_name,' ',last_name) as Full_name from employees;

### 19. Retrieve the first 5 records from the employees table.

select * from employees
limit 5;

### 20. Find the number of employees who receive a commission (where commission_pct is not NULL).

select count(commission_pct) as total_employee
from employees;

select sum(case 
	when commission_pct is not null then 1 else 0
    end) total_employees
from employees;