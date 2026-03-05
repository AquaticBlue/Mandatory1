USE tech_company;

-- Display Table employees

    SELECT *
    FROM employees;

-- Display Table departmens

    SELECT *
    FROM departments;

-- =======================================================================
-- Single Table Assignments

-- 1. Find the employee number for employees named MARTIN.
-- Gennemgår employee_number fra table employees og søger employee_name 'MARTIN'

    SELECT employee_number
    FROM employees
    WHERE employee_name = 'MARTIN';

-- 2. Find the employee(s) with a salary greater than 1500.
-- * Alle dem som opnår condition, condition er salary > 1500.

    SELECT *
    FROM employees
    WHERE salary > 1500;

-- 3. List the names of salesmen that earn more than 1300.
-- We combine conditions using AND

    SELECT *
    FROM employees
    WHERE job_title = 'SALESMAN' AND salary > 1300;

-- 4. List the names of employees that are not salesmen.
-- We make a not-condition by != or <>

    SELECT *
    FROM employees
    WHERE job_title != 'SALESMAN';

-- 5. List the names of all clerks together with their salary with a deduction of 10%.
-- Displaying a new table with two columns sepparated by ",". Calculating salary in second column and naming it by AS

    SELECT employee_name,
           salary * 0.90 AS salary_after_deduction
    FROM employees
    WHERE job_title = 'CLERK';

-- 6. Find the name of employees hired before May 1981.
-- SQL uses dates in the 'YYYY-MM-DD' format

    SELECT employee_name
    FROM employees
    WHERE hire_date < '1981-05-01';

-- 7. List employees sorted by salary in descending order (i.e. highest salary first).
-- Sorting in SQL is used by ORDER BY, it is automated to ascending order or alphabetical, adding DESC changes it to descending order.

    SELECT employee_name, salary
    FROM employees
    ORDER BY salary DESC;

-- 8. List departments sorted by location.

    SELECT *
    FROM departments
    ORDER BY office_location;

-- 9. Find name of the department located in New York.

    SELECT department_name
    FROM departments
    WHERE office_location = 'NEW YORK';

-- 10. You have proven your worth at the company. Your colleague comes to you trying to remember what's-his-name. It starts with a J and ends with S. Can you help her?
-- % is called a wildcard, it basically means 'something', so when using %S, it means there is something before the S.
-- LIKE searches for patterns in text.

    SELECT employee_name
    FROM employees
    WHERE employee_name LIKE 'J%S';

-- 11. Maybe that wasn't helpful. "Oh yeah, I remember now!" they say and tell you that he is a manager.

    SELECT employee_name
    FROM employees
    WHERE employee_name LIKE 'J%S' AND job_title = 'MANAGER';

-- 12. How many employees are there in each department?
-- COUNT counts what is inside (), in this case all that fit
-- GROUP BY groups rows that have the same value

    SELECT COUNT(*)
    FROM employees
    GROUP BY department_number;


-- ===============================================================================
-- Aggregate Functions

-- 1. For the first assignment, take on the hat of a Data Analyst. You've been tasked to create a summary of interesting data.
-- Average salary for job title
    SELECT job_title, AVG(salary)
    FROM employees
    GROUP BY job_title;

-- 2. List the number of employees.

    SELECT COUNT(*)
    FROM employees;

-- 3. List the sum of all salaries (excluding commission which are bonuses added to the base salaries).
-- uncertain about wording of assignment
-- Without subtracting the commissions

    SELECT SUM(salary)
    FROM employees;

-- Adding the commissions

    SELECT SUM(salary) + SUM(commission)
    FROM employees;

-- 4. List the average salary for employees in department 20.

    SELECT AVG(salary)
    FROM employees
    WHERE department_number = 20;

-- 5. List the unique job titles in the company.

    SELECT DISTINCT job_title
    FROM employees;

-- 6. List the number of employees in each department.

    SELECT department_number, COUNT(*)
    FROM employees
    GROUP BY department_number;

-- 7. List in decreasing order the maximum salary in each department together with the department number.

    SELECT department_number, MAX(salary) AS max_salary
    FROM employees
    GROUP BY department_number
    ORDER BY max_salary DESC;

-- 8. List total sum of salary and commission for all employees.

    SELECT employee_name, SUM(salary) + sum(IFNULL(commission, 0)) AS Sum
    FROM employees
    GROUP BY employee_number;

-- 9. Subquery time! Select the name and salary of employees whose salary is above average: WHERE salary > (SELECT AVG(salary) FROM employees).