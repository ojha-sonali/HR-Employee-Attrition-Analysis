
-- =====================================================
-- Project: HR Employee Attrition Analysis
-- Database: PostgreSQL
-- Phase 2: Business Analysis
-- Objective: Identify patterns associated with employee
-- attrition and support workforce retention strategies.
-- =====================================================


-- Q1: Which departments have the highest attrition rate?

SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes'
        THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct
FROM hr_attrition
GROUP BY Department
ORDER BY attrition_pct DESC;


-- Q2: How does monthly income relate to attrition?

SELECT
    CASE
        WHEN MonthlyIncome IS NULL THEN 'Unknown'
        WHEN MonthlyIncome < 3000 THEN 'Low (under 3k)'
        WHEN MonthlyIncome < 6000 THEN 'Mid (3k-6k)'
        WHEN MonthlyIncome < 12000 THEN 'Upper Mid (6k-12k)'
        ELSE 'High (12k+)'
    END AS salary_band,
    COUNT(*) AS employees,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct
FROM hr_attrition
GROUP BY salary_band
ORDER BY attrition_pct DESC;


-- Q3: Is overtime associated with higher attrition?

SELECT
    OverTime,
    COUNT(*) AS employees,
    SUM(CASE WHEN Attrition = 'Yes'
        THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct
FROM hr_attrition
GROUP BY OverTime
ORDER BY attrition_pct DESC;


-- Q4: How does job satisfaction relate to attrition?

SELECT
    JobSatisfaction,
    CASE JobSatisfaction
        WHEN 1 THEN 'Low'
        WHEN 2 THEN 'Medium'
        WHEN 3 THEN 'High'
        WHEN 4 THEN 'Very High'
        ELSE 'Unknown'
    END AS satisfaction_label,
    COUNT(*) AS employees,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct
FROM hr_attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- Q5: How does work-life balance relate to attrition?

SELECT
    WorkLifeBalance,
    CASE WorkLifeBalance
        WHEN 1 THEN 'Bad'
        WHEN 2 THEN 'Good'
        WHEN 3 THEN 'Better'
        WHEN 4 THEN 'Best'
        ELSE 'Unknown'
    END AS wlb_label,
    COUNT(*) AS employees,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct
FROM hr_attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;


-- Q6: Which age groups experience higher attrition?

SELECT
    CASE
        WHEN Age IS NULL THEN 'Unknown'
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age <= 35 THEN '25-35'
        WHEN Age <= 45 THEN '36-45'
        ELSE 'Over 45'
    END AS age_group,
    COUNT(*) AS employees,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct,
    ROUND(AVG(MonthlyIncome), 0) AS avg_salary
FROM hr_attrition
GROUP BY age_group
ORDER BY attrition_pct DESC;


-- Q7: Is time since last promotion associated
-- with employee attrition?

SELECT
    CASE
        WHEN YearsSinceLastPromotion IS NULL THEN 'Unknown'
        WHEN YearsSinceLastPromotion = 0 THEN '0 years'
        WHEN YearsSinceLastPromotion BETWEEN 1 AND 2
            THEN '1-2 years'
        WHEN YearsSinceLastPromotion BETWEEN 3 AND 5
            THEN '3-5 years'
        ELSE 'Over 5 years'
    END AS promotion_gap,
    COUNT(*) AS employees,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct
FROM hr_attrition
GROUP BY promotion_gap
ORDER BY attrition_pct DESC;


-- Q8: Identify employee segments with high attrition
-- Exclude groups containing fewer than 10 employees.

SELECT
    Department,
    JobRole,
    OverTime,
    ROUND(AVG(MonthlyIncome), 0) AS avg_salary,
    ROUND(AVG(YearsSinceLastPromotion), 1)
        AS avg_years_since_promo,
    COUNT(*) AS employees,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS attrition_pct
FROM hr_attrition
GROUP BY Department, JobRole, OverTime
HAVING COUNT(*) >= 10
ORDER BY attrition_pct DESC
LIMIT 15;
