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

    SELECT employee_name, salary
    FROM employees
    WHERE salary > (SELECT AVG(salary) FROM employees);

-- ===========================================================================
-- JOIN Assignments

-- 1. Create an INNER JOIN between employees and departments to get the department name for each employee. Show all columns.
-- INNER JOIN is used to combine tables. Only uses those results where the data
    -- is matching. The foreign key in this case, meaning the data category that
    -- is unique but a common denominator for both tables, is the employee_number.
    -- Therefor when an employee_number is equal null, that employee will not be
    -- on the new combined table.

    SELECT *
    FROM employees
    INNER JOIN departments
    ON employees.department_number = departments.department_number;

-- 2. Continue from the last task. Show two columns. The employee_name and their corresponding department_name. Oh, and can you sort them alphabetically (A-Z)?

    SELECT employee_name, department_name
    FROM employees
    INNER JOIN departments
    ON employees.department_number = departments.department_number
    ORDER BY employee_name;

-- 3. Now is the time to make a LEFT JOIN. Let's look at employee_name and department_name only. There is one more person this time who didn't show in the previous query. Who is it and why?
-- A JOIN LEFT keeps everything from the so-called left table, and adds what is queried from the right.

    SELECT employee_name, department_name
    FROM employees
    LEFT JOIN departments
    ON employees.department_number = departments.department_number
    ORDER BY employee_name;

    -- KING is now on the table, because an INNER JOIN only uses those that match,
    -- and since KING did not have an employee_number, it was not used. LEFT JOIN
    -- keeps everything from the left table, in which KING is in, so he is applied.

-- 4. Consider this query:
-- One department is missing. Which one and why? (Look in the database).
-- JOIN and INNER JOIN are the same

    SELECT departments.department_name, COUNT(employees.employee_number)
    FROM employees
    JOIN departments
    ON departments.department_number = employees.department_number
    GROUP BY department_name;

    -- The department that is missing is OPERATIONS, since there are no employees
    -- under that department and it is an INNER JOIN, it means that there are
    -- no common elements for that department between the two tables.






