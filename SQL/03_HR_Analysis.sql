USE hr_analytics;
#Total Employees
SELECT COUNT(*) AS Total_Employees
FROM employee_attrition;

#Employees Left
SELECT COUNT(*) AS Employees_Left
FROM employee_attrition
WHERE Attrition='Yes';

#Attrition Rate
SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100/COUNT(*),
2
) AS Attrition_Rate
FROM employee_attrition;

#Department-wise Attrition
SELECT
Department,
COUNT(*) AS Employees_Left
FROM employee_attrition
WHERE Attrition='Yes'
GROUP BY Department
ORDER BY Employees_Left DESC;

#Gender-wise Attrition
SELECT
Gender,
COUNT(*) AS Employees_Left
FROM employee_attrition
WHERE Attrition='Yes'
GROUP BY Gender;

#Average Salary by Department
SELECT
Department,
ROUND(AVG(MonthlyIncome),2) AS Average_Salary
FROM employee_attrition
GROUP BY Department
ORDER BY Average_Salary DESC;

#Overtime vs Attrition
SELECT
OverTime,
Attrition,
COUNT(*) AS Total
FROM employee_attrition
GROUP BY OverTime, Attrition;

#Job Satisfaction Analysis
SELECT
JobSatisfaction,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

#Average Age by Department
SELECT
Department,
ROUND(AVG(Age),2) AS Average_Age
FROM employee_attrition
GROUP BY Department;

#Top Job Roles with Highest Attrition
SELECT
JobRole,
COUNT(*) AS Attrition_Count
FROM employee_attrition
WHERE Attrition='Yes'
GROUP BY JobRole
ORDER BY Attrition_Count DESC;
