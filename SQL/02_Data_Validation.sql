USE hr_analytics;

-- Total Records
SELECT COUNT(*) AS Total_Employees
FROM employee_attrition;

-- Check Missing Values
SELECT *
FROM employee_attrition
WHERE
Age IS NULL
OR Department IS NULL
OR JobRole IS NULL;

-- Check Duplicate Employee Numbers
SELECT EmployeeNumber,
COUNT(*)
FROM employee_attrition
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

-- View Sample Data
SELECT *
FROM employee_attrition
LIMIT 10;