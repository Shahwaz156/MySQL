-- 1. Safely recreate the database for clean practice runs
DROP DATABASE IF EXISTS interview_commands_practice;
CREATE DATABASE interview_commands_practice;
USE interview_commands_practice;

SET autocommit = 1;

-- 2. Create table with proper constraints
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(60) NOT NULL,
    department VARCHAR(30) NOT NULL,
    city VARCHAR(40),
    salary DECIMAL(10, 2) CHECK (salary > 0),
    employment_status ENUM('Active', 'Inactive') DEFAULT 'Active',
    phone VARCHAR(15) UNIQUE
) ENGINE = InnoDB;

-- 3. Insert sample records
INSERT INTO employees
    (employee_id, employee_name, department, city, salary, employment_status, phone)
VALUES
    (1, 'Rahul Sharma', 'IT', 'Delhi', 45000.00, 'Active', '9000000001'),
    (2, 'Priya Verma', 'HR', 'Mumbai', 42000.00, 'Active', '9000000002'),
    (3, 'Amit Patel', 'Sales', 'Ahmedabad', 38000.00, 'Inactive', '9000000003'),
    (4, 'Anjali Singh', 'IT', 'Kolkata', 50000.00, 'Active', '9000000004'),
    (5, 'Vijay Kumar', 'Finance', 'Bangalore', 55000.00, 'Active', '9000000005'),
    (6, 'Sanjay Reddy', 'Sales', 'Hyderabad', 36000.00, 'Active', '9000000006'),
    (7, 'Megha Iyer', 'IT', 'Chennai', 48000.00, 'Active', '9000000007'),
    (8, 'Neha Gupta', 'HR', 'Delhi', 32000.00, 'Inactive', '9000000008'),
    (9, 'Arjun Mehta', 'Finance', 'Pune', 52000.00, 'Active', '9000000009'),
    (10, 'Pooja Shah', 'Sales', 'Mumbai', 40000.00, 'Active', '9000000010');
    SELECT * FROM employees;
    
    
    

-- QUESTION 1
-- Insert one employee

INSERT INTO employees
    (employee_id, employee_name, department, city, salary, employment_status, phone)
VALUES
    (11, 'Karan Malhotra', 'IT', 'Noida', 41000.00, 'Active', '9000000011');
    
SELECT * FROM employees WHERE employee_id = 11;




-- QUESTION 2
-- Insert several employees in one statement

INSERT INTO employees
    (employee_id, employee_name, department, city, salary, employment_status, phone)
VALUES
    (12, 'Simran Kaur', 'HR', 'Delhi', 35000.00, 'Active', '9000000012'),
    (13, 'Rohan Das', 'Sales', 'Pune', 33000.00, 'Inactive', '9000000013');

SELECT * FROM employees
WHERE employee_id IN (12, 13);




-- QUESTION 3
-- Update two values in one row

UPDATE employees
SET city = 'Gurgaon',
    salary = 46000.00
WHERE employee_id = 11;

SELECT * FROM employees
WHERE employee_id = 11;




-- QUESTION 4
-- Apply a 10% salary increase to employees 1, 4, and 7

UPDATE employees
SET salary = salary * 1.10
WHERE employee_id IN (1, 4, 7);

SELECT employee_id, employee_name, salary
FROM employees
WHERE employee_id IN (1, 4, 7);




-- QUESTION 5
-- Delete employees 3, 8, and 13
 
DELETE FROM employees
WHERE employee_id IN (3, 8, 13);

SELECT * FROM employees;



-- ----------------------------------------------------------------------------
-- Questions 6 to 10: ALTER TABLE & RENAME TABLE (DDL)
-- ----------------------------------------------------------------------------



-- QUESTION 6
-- Add email column

ALTER TABLE employees
ADD COLUMN email VARCHAR(100) NULL;

DESC employees;




-- QUESTION 7
-- Change the size of a column.

ALTER TABLE employees
MODIFY COLUMN phone VARCHAR(20) NULL;

DESC employees;




-- QUESTION 8
-- Rename city to work_city column

ALTER TABLE employees
RENAME COLUMN city TO work_city;
DESC employees;




-- QUESTION 9
-- Remove email column

ALTER TABLE employees
DROP COLUMN email;

DESC employees;




-- QUESTION 10
-- Rename table from employees to staff

RENAME TABLE employees TO staff;
SHOW TABLES;

SELECT * FROM staff;


-- ----------------------------------------------------------------------------
-- Questions 11 to 15: Transactions, Savepoints, TRUNCATE, and DROP
-- ----------------------------------------------------------------------------



-- QUESTION 11
-- Insert employee 14, update employee 2 salary to 45000.00, COMMIT, test ROLLBACK

START TRANSACTION;

INSERT INTO staff
    (employee_id, employee_name, department, work_city, salary, employment_status, phone)
VALUES
    (14, 'Nisha Rao', 'IT', 'Noida', 44000.00, 'Active', '9000000014');

UPDATE staff
SET salary = 45000.00
WHERE employee_id = 2;

COMMIT;

-- ROLLBACK after COMMIT
ROLLBACK;
SELECT employee_id, employee_name, work_city, salary
FROM staff
WHERE employee_id IN (2, 14);




-- QUESTION 12
-- Update employee 5 salary to 60000.00, delete employee 6, then ROLLBACK both

START TRANSACTION;

UPDATE staff
SET salary = 60000.00
WHERE employee_id = 5;

DELETE FROM staff
WHERE employee_id = 6;

ROLLBACK;

SELECT * FROM staff
WHERE employee_id = 5;

SELECT * FROM staff
WHERE employee_id = 6;




-- QUESTION 13
-- Savepoints on employee 14

START TRANSACTION;

-- a) Set salary to 47000.00 -> SAVEPOINT salary_saved
UPDATE staff
SET salary = 47000.00
WHERE employee_id = 14;
SAVEPOINT salary_saved;

-- b) Set work_city to Jaipur -> SAVEPOINT city_saved
UPDATE staff
SET work_city = 'Jaipur'
WHERE employee_id = 14;
SAVEPOINT city_saved;

-- c) Delete employee 14, then roll back only to city_saved (undoes delete)
DELETE FROM staff
WHERE employee_id = 14;
ROLLBACK TO SAVEPOINT city_saved;

-- d) Roll back to salary_saved (undoes work_city = 'Jaipur'), then COMMIT
ROLLBACK TO SAVEPOINT salary_saved;
COMMIT;

-- Final state: salary = 47000.00 (kept), work_city = 'Noida' (Jaipur undone), row kept
SELECT employee_id, employee_name, work_city, salary
FROM staff
WHERE employee_id = 14;




-- QUESTION 14
-- TRUNCATE TABLE staff inside a transaction, then ROLLBACK

START TRANSACTION;

TRUNCATE TABLE staff;

ROLLBACK;

SELECT * FROM staff;
DESC staff;




-- QUESTION 15
-- Drop table staff and database interview_commands_practice

DROP TABLE staff;
DROP DATABASE interview_commands_practice;