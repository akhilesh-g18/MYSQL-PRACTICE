-- 1. Display all employee records
SELECT *
FROM employee;


-- 2. Modify salary column datatype
ALTER TABLE employee
MODIFY COLUMN salary DECIMAL(10, 2);


-- 3. Insert multiple employee records
INSERT INTO employee (
    emp_id,
    emp_name,
    salary,
    dept_id,
    age,
    manager_id,
    city
)
VALUES
    (116, 'Aditya',     62500.50, 10, 29, 105, 'Nagpur'),
    (117, 'Kavya',      41500.75, 20, 26, 105, 'Mysuru'),
    (118, 'Manoj',      58000.00, 30, 38, 104, 'Kochi'),
    (119, 'Isha',       33500.25, 10, 23, 105, 'Jaipur'),
    (120, 'Varun',      72000.50, 20, 40, NULL, 'Indore'),
    (121, 'Shreya',     49500.00, 30, 28, 104, 'Surat'),
    (122, 'Nikhil',     46500.50, 10, 32, 105, 'Nashik'),
    (123, 'Tanvi',      54500.75, 20, 30, NULL, 'Noida'),
    (124, 'Pranav',     61000.25, 30, 35, 104, 'Lucknow'),
    (125, 'Aishwarya',  39500.00, 10, 24, 105, 'Vijayawada');


-- 4. Count employees in each department
SELECT
    dept_id,
    COUNT(*) AS total_emp
FROM employee
GROUP BY dept_id;


-- 5. Display departments having more than 5 employees
SELECT
    dept_id,
    COUNT(*) AS total_emp
FROM employee
GROUP BY dept_id
HAVING COUNT(*) > 5;


-- 6. Display unique cities
SELECT DISTINCT
    city
FROM employee;


-- 7. Categorize employees based on salary using CASE
SELECT
    emp_name,
    salary,
    CASE
        WHEN salary >= 65000 THEN 'HIGH SALARY'
        WHEN salary >= 50000 THEN 'MEDIUM SALARY'
        ELSE 'LOW SALARY'
    END AS salary_category
FROM employee
ORDER BY salary;


-- 8. Display top 3 highest-paid employees
SELECT
    emp_name,
    salary
FROM employee
ORDER BY salary DESC
LIMIT 3;


-- 9. Aggregate functions on employee table
SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary
FROM employee;


-- 10. ROW_NUMBER() window function
SELECT
    emp_name,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS row_num
FROM employee;


-- 11. RANK() window function
SELECT
    emp_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employee;


-- 12. Select database
USE employees;


-- 13. Department-wise employee salary ranking
SELECT
    emp_name,
    dept_id,
    salary,
    RANK() OVER (
        PARTITION BY dept_id
        ORDER BY salary DESC
    ) AS dept_rank
FROM employee;
