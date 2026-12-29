-- ==========================================
-- 1. HOUSE INFORMATION DATABASE
-- ==========================================

-- Create database
CREATE DATABASE HouseInfo;

-- Select database
USE HouseInfo;

-- Create Houses table
CREATE TABLE Houses (
    DoorNo VARCHAR(20),
    Street VARCHAR(50),
    pincode INT
);

-- Insert records into Houses table
INSERT INTO Houses
VALUES
    ('201-1', 'sai nagar', 516003),
    ('5-27b-2', 'egoti palli', 516107),
    ('5-03', 'penumur', 517126);

-- Disable safe update mode
SET SQL_SAFE_UPDATES = 0;

-- Delete a record
DELETE FROM Houses
WHERE pincode = 517126;

-- Enable safe update mode
SET SQL_SAFE_UPDATES = 1;

-- Display all records
SELECT *
FROM Houses;

-- Add a new column
ALTER TABLE Houses
ADD COLUMN email VARCHAR(50);

-- Rename column Street to Street_name
ALTER TABLE Houses
RENAME COLUMN Street TO Street_name;

-- Describe table structure
DESC Houses;

-- Drop email column
ALTER TABLE Houses
DROP COLUMN email;


-- ==========================================
-- 2. EMPLOYEE INFORMATION DATABASE
-- ==========================================

-- Create database
CREATE DATABASE employees;

-- Select database
USE employees;

-- Create empInfo table
CREATE TABLE empInfo (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    salary INT,
    dept VARCHAR(20)
);

-- Insert records
INSERT INTO empInfo (name, age, salary, dept)
VALUES
    ('sai pradeep', 21, 30000, 'development'),
    ('vivek', 21, 50000, 'backend'),
    ('sunil', 19, 1000000, 'IT'),
    ('kumar', 21, 1000000, 'Trading'),
    ('Akhil', 20, 10000, 'CEO');

-- Display all records
SELECT *
FROM empInfo;

-- Set AUTO_INCREMENT starting value
ALTER TABLE empInfo
AUTO_INCREMENT = 100;

-- Disable safe update mode
SET SQL_SAFE_UPDATES = 0;

-- Update employee IDs
UPDATE empInfo
SET emp_id = emp_id + 100;

-- Update salary of employee with ID 105
UPDATE empInfo
SET salary = 45000
WHERE emp_id = 105;


-- ==========================================
-- 3. DEPARTMENT AND EMPLOYEE TABLES
-- ==========================================

-- Select database
USE employees;

-- Display all tables
SHOW TABLES;

-- Create department table
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Create employee table
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(40),
    salary DECIMAL(5, 2),
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES department (dept_id)
);

-- Insert records into department table
INSERT INTO department
VALUES
    (10, 'IT'),
    (20, 'HR'),
    (30, 'Finace');

-- Modify salary column datatype
ALTER TABLE employee
MODIFY salary DECIMAL(10, 2);

-- Insert records into employee table
INSERT INTO employee
VALUES
    (101, 'Pradeep', 40000, 10),
    (102, 'Sunil', 45000, 10),
    (103, 'ganesh', 35000, 20),
    (104, 'vivek', 50000, 30);

-- Display employee names with department names using JOIN
SELECT
    e.emp_name,
    d.dept_name
FROM employee e
JOIN department d
    ON e.dept_id = d.dept_id;
