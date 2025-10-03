-- Step 1: Create Database (if not already created)
CREATE DATABASE IF NOT EXISTS companyDB;
USE companyDB;

-- Step 2: Create a sample table
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Step 3: Insert sample data
INSERT INTO employees (emp_name, department, salary) VALUES
('Alice', 'HR', 40000),
('Bob', 'Finance', 55000),
('Charlie', 'IT', 70000),
('David', 'Finance', 60000),
('Eve', 'IT', 75000);

-- Step 4: Create a Stored Procedure
-- Procedure: Get employees of a given department
DELIMITER //
CREATE PROCEDURE GetEmployeesByDept(IN deptName VARCHAR(50))
BEGIN
    SELECT emp_id, emp_name, salary
    FROM employees
    WHERE department = deptName;
END //
DELIMITER ;

-- Step 5: Call the procedure
CALL GetEmployeesByDept('Finance');

-- Step 6: Create a Function
-- Function: Calculate yearly bonus (10% of salary)
DELIMITER //
CREATE FUNCTION CalculateBonus(empSalary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE bonus DECIMAL(10,2);
    SET bonus = empSalary * 0.10;
    RETURN bonus;
END //
DELIMITER ;

-- Step 7: Use the function
SELECT emp_name, salary, CalculateBonus(salary) AS Bonus
FROM employees;
