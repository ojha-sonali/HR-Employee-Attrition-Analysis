# HR-Employee-Attrition-Analysis
# HR Employee Attrition Analysis Using SQL

## Project Overview

Employee attrition is a significant challenge for organizations, affecting workforce stability, productivity and recruitment costs.

This project uses PostgreSQL to analyze employee data and identify patterns associated with attrition across departments, compensation levels, overtime, job satisfaction, work-life balance and career progression.

The objective is to translate raw HR data into actionable business insights that support employee retention strategies.

## Business Objectives

- Calculate the overall employee attrition rate.
- Identify departments with higher employee attrition.
- Examine the relationship between compensation and attrition.
- Evaluate overtime, job satisfaction and work-life balance.
- Analyze attrition across age groups and promotion gaps.
- Identify employee segments with disproportionately high attrition rates.

## Tools and Technologies

- PostgreSQL — Database management and analysis
- SQL — Data exploration, transformation and business analysis
- pgAdmin 4 — Query execution
- GitHub — Project documentation and version control

## Dataset Overview

The project uses the IBM HR Employee Attrition dataset, a fictional HR dataset designed for analytics practice.

| Metric | Value |
|---|---:|
| Total employee records | 1,470 |
| Dataset attributes | 35 |
| Employees who left | 237 |
| Employees who remained | 1,233 |
| Overall attrition rate | 16.12% |

Key attributes include department, job role, monthly income, age, overtime, job satisfaction, work-life balance and years since last promotion.

## Project Methodology

### 1. Database Setup

Created a PostgreSQL database table with appropriate data types and imported the employee dataset from a CSV file.

### 2. Exploratory Data Analysis

Developed SQL queries to examine dataset size, duplicate employee IDs, missing values, employee demographics and attrition distribution.

### 3. Business Analysis

Developed eight business-focused SQL queries to investigate employee attrition across different workforce segments.

### 4. Business Insights and Recommendations

Translated analytical findings into practical recommendations for HR decision-making.

## Key Findings

### 1. Overall Employee Attrition

The overall attrition rate was 16.12%, with 237 out of 1,470 employees leaving the organization.

![Overall Attrition](results/01_overall_attrition.png)

### 2. Department-wise Attrition

| Department | Employees | Attrition Rate |
|---|---:|---:|
| Sales | 446 | 20.63% |
| Human Resources | 63 | 19.05% |
| Research & Development | 961 | 13.84% |

Sales recorded the highest attrition rate, while Research & Development recorded the highest absolute number of departures.

![Department Attrition](results/02_department_attrition.png)

### 3. Monthly Income and Attrition

Employees in the lowest income band recorded an attrition rate of 28.61%, compared with 5.64% among employees in the highest income band.

The lowest-income group experienced approximately five times the attrition rate of the highest-income group.

![Salary Attrition](results/03_salary_attrition.png)

### 4. Overtime and Attrition

| Overtime Status | Employees | Attrition Rate |
|---|---:|---:|
| Yes | 416 | 30.53% |
| No | 1,054 | 10.44% |

Employees working overtime experienced approximately 2.92 times the attrition rate of employees who did not work overtime.

Although overtime employees represented only 28.30% of the workforce, they accounted for 53.59% of all employee departures.

![Overtime Attrition](results/04_overtime_attrition.png)

## Additional Analysis

The project also examines:

- Job satisfaction and employee attrition
- Work-life balance and employee attrition
- Age-based workforce segmentation
- Years since last promotion
- High-attrition segments based on department, job role and overtime

The corresponding SQL queries and outputs are available in the repository.

## Business Recommendations

- **Compensation Review:** Evaluate salary competitiveness and compensation progression for lower-income employees.
- **Workload Management:** Review overtime policies, staffing requirements and workload distribution.
- **Department-Specific Retention:** Investigate retention challenges within Sales and Human Resources.
- **Career Development:** Evaluate promotion opportunities, professional development and internal mobility.
- **Employee Engagement:** Conduct employee feedback surveys and investigate workplace satisfaction.

## SQL Skills Demonstrated

- Aggregate functions
- Conditional aggregation
- CASE WHEN statements
- GROUP BY and HAVING clauses
- Data segmentation
- NULL handling
- Data quality validation
- KPI calculations
- Multi-column grouping
- Descriptive and exploratory data analysis

## Repository Structure

| File | Description |
|---|---|
| 01_create_table.sql | Database table schema |
| 02_data_exploration.sql | Exploratory analysis and data quality checks |
| 03_attrition_analysis.sql | Business-focused SQL queries |
| results/ | SQL query outputs |
| README.md | Project documentation |

## Limitations

- The dataset is fictional and may not represent actual organizational behavior.
- The analysis identifies associations rather than causal relationships.
- The dataset does not provide a defined reporting period for calculating annual employee turnover.
- Small employee segments may produce less reliable attrition percentages.
- The analysis is descriptive and does not predict individual employee resignations.

## Interactive Excel Dashboard

Developed an interactive Excel dashboard to complement the SQL-based HR attrition analysis and visualize key workforce trends.

### Dashboard Features

- KPI summaries for total employees, attrition count and attrition rate.
- Interactive slicers for dynamic data filtering.
- PivotTables for workforce segmentation.
- Charts visualizing attrition across departments, job roles and age groups.
- Business insights supporting employee retention strategies.

### Download Dashboard

[Download Interactive Excel Dashboard](hr_attrition_dashboard.xlsx.xlsx)

Download and open the workbook in Microsoft Excel to explore the interactive dashboard.

## Conclusion

This project demonstrates how SQL can transform raw employee data into meaningful business insights. The analysis highlights compensation, overtime and departmental differences as important areas for further investigation when developing employee retention strategies.

The project combines technical SQL skills with business problem-solving and analytical decision-making.
