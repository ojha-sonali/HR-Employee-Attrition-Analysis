
-- Project: HR Employee Attrition Analysis
-- Phase 1: Data Exploration and Validation

-- 1. Preview the dataset
SELECT *
FROM hr_attrition
LIMIT 10;


-- 2. Count total employees
SELECT COUNT(*) AS total_employees
FROM hr_attrition;


-- 3. Check for duplicate employee IDs
SELECT EmployeeNumber, COUNT(*) AS occurrences
FROM hr_attrition
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;


-- 4. Check for missing values in key columns
SELECT
    COUNT(*) - COUNT(Age) AS missing_age,
    COUNT(*) - COUNT(Attrition) AS missing_attrition,
    COUNT(*) - COUNT(Department) AS missing_department,
    COUNT(*) - COUNT(MonthlyIncome) AS missing_income,
    COUNT(*) - COUNT(JobRole) AS missing_job_role,
    COUNT(*) - COUNT(OverTime) AS missing_overtime
FROM hr_attrition;


-- 5. Explore employee departments
SELECT DISTINCT Department
FROM hr_attrition;


-- 6. Explore different job roles
SELECT DISTINCT JobRole
FROM hr_attrition;


-- 7. Check attrition distribution
SELECT Attrition, COUNT(*) AS employees
FROM hr_attrition
GROUP BY Attrition;


-- 8. Understand employee demographics
SELECT
    MIN(Age) AS minimum_age,
    MAX(Age) AS maximum_age,
    ROUND(AVG(Age), 2) AS average_age,
    MIN(MonthlyIncome) AS minimum_salary,
    MAX(MonthlyIncome) AS maximum_salary,
    ROUND(AVG(MonthlyIncome), 2) AS average_salary
FROM hr_attrition;


-- 9. Calculate overall attrition rate
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes'
        THEN 1 ELSE 0 END) AS left_company,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate
FROM hr_attrition;
