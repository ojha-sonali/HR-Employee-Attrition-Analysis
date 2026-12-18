# HR Employee Attrition — Business Analysis and Insights

## 1. Executive Summary

This analysis examines employee attrition across 1,470 employee records and 35 workforce attributes using PostgreSQL.

A total of 237 employees left the organization, resulting in an overall attrition rate of 16.12%.

The analysis identified several workforce characteristics associated with elevated attrition, particularly 
overtime, lower compensation, poor work-life balance, younger employee groups and specific job roles.

The objective is to support data-driven HR decision-making by identifying employee segments that warrant 
further investigation and targeted retention initiatives.

## 2. Overall Employee Attrition

| KPI | Value |
|---|---:|
| Total employees | 1,470 |
| Employees who left | 237 |
| Employees who remained | 1,233 |
| Overall attrition rate | 16.12% |
| Non-attrition percentage | 83.88% |

The overall attrition rate serves as an internal benchmark for comparing different employee segments.

## 3. Department-wise Attrition

### Business Question

Which departments experience the highest employee attrition?

| Department | Employees | Departures | Attrition Rate |
|---|---:|---:|---:|
| Sales | 446 | 92 | 20.63% |
| Human Resources | 63 | 12 | 19.05% |
| Research & Development | 961 | 133 | 13.84% |

### Business Insight

Sales recorded the highest attrition rate, exceeding the company-wide baseline by 4.51 percentage points.

Research & Development recorded the highest absolute number of departures despite having the lowest attrition rate.

### Recommendation

Investigate retention challenges within Sales, including workload, compensation structures, performance
expectations and career development opportunities. Monitor absolute employee departures in Research & Development to 
support workforce planning.

## 4. Compensation and Attrition

### Business Question

Is lower monthly income associated with higher employee attrition?

| Salary Band | Employees | Attrition Rate |
|---|---:|---:|
| Low — Under 3,000 | 395 | 28.61% |
| Mid — 3,000 to under 6,000 | 519 | 12.72% |
| Upper Mid — 6,000 to under 12,000 | 361 | 13.02% |
| High — 12,000 and above | 195 | 5.64% |

### Business Insight

Employees in the lowest salary band experienced approximately 5.07 times the attrition rate of employees in 
the highest salary band.

The lowest-income group exceeded the overall attrition baseline by 12.49 percentage points.

### Recommendation

Review compensation competitiveness, salary progression and professional development opportunities for
lower-income employees. Conduct further analysis controlling for job role, experience and seniority before
recommending compensation changes.

## 5. Overtime and Attrition

### Business Question

Do employees working overtime experience higher attrition?

| Overtime | Employees | Departures | Attrition Rate |
|---|---:|---:|---:|
| Yes | 416 | 127 | 30.53% |
| No | 1,054 | 110 | 10.44% |

### Business Insight

Employees working overtime experienced approximately 2.92 times the attrition rate of employees who did not work overtime.

Although overtime employees represented only 28.30% of the workforce, they accounted for 53.59% of all departures.

### Recommendation

Review staffing capacity, workload distribution and overtime policies. Investigate whether workload-related
challenges contribute to employee dissatisfaction and departures.

## 6. Job Satisfaction and Attrition

### Business Question

Is lower job satisfaction associated with higher attrition?

### Key Findings

- Employees reporting low job satisfaction recorded an attrition rate of 22.84%.
- Employees reporting medium satisfaction recorded an attrition rate of 16.43%.
- Employees reporting high satisfaction recorded an attrition rate of 16.52%.

### Business Insight

Employees reporting low job satisfaction experienced an attrition rate 6.72 percentage points above the overall baseline.

The similarity between medium and high satisfaction groups suggests that job satisfaction alone does not fully 
explain employee departures.

### Recommendation

Conduct employee engagement surveys, manager feedback sessions and stay interviews to identify workplace 
concerns and opportunities for improvement.

## 7. Work-Life Balance and Attrition

### Business Question

How does work-life balance relate to employee attrition?

### Key Findings

- Employees reporting bad work-life balance recorded an attrition rate of 31.25%.
- Employees reporting good work-life balance recorded an attrition rate of 16.86%.
- Employees reporting better work-life balance recorded an attrition rate of 14.22%.

### Business Insight

Employees reporting poor work-life balance experienced nearly twice the company-wide attrition rate.

The results suggest that workload management and employee well-being deserve further investigation.

### Recommendation

Evaluate flexible working arrangements, workload expectations, scheduling practices and employee well-being initiatives.

## 8. Age Group Analysis

### Business Question

Which age groups experience higher employee attrition?

| Age Group | Employees | Attrition Rate | Average Monthly Income |
|---|---:|---:|---:|
| Under 25 | 97 | 39.18% | 2,659 |
| 25–35 | 632 | 19.30% | 4,865 |
| Over 45 | 273 | 12.45% | 10,630 |

### Business Insight

Employees under 25 recorded an attrition rate of 39.18%, approximately 2.43 times the company-wide baseline.

This group also recorded a substantially lower average monthly income than the older groups shown.

Age, compensation, experience and career stage may be interrelated.

### Recommendation

Strengthen onboarding, mentorship, training and career development programs. Use demographic findings to evaluate
inclusive workforce policies rather than make individual employment decisions based on age.

## 9. Promotion Gap and Attrition

### Business Question

Does a longer period without promotion correspond to higher employee attrition?

### Key Findings

- Employees with zero years since their last promotion recorded an attrition rate of 18.93%.
- Employees with more than five years since their last promotion recorded an attrition rate of 16.28%.
- Employees with one to two years since their last promotion recorded an attrition rate of 14.73%.

### Business Insight

The results do not demonstrate a consistent increase in attrition as the promotion gap increases.

The zero-year category may include newly hired employees as well as recently promoted employees.

### Recommendation

Conduct additional analysis combining employee tenure, job level and promotion history before drawing conclusions
about career stagnation.

## 10. High-Attrition Employee Segments

### Business Question

Which combinations of department, job role and overtime status experience the highest attrition rates?

| Department | Job Role | Overtime | Employees | Average Monthly Income | Attrition Rate |
|---|---|---|---:|---:|---:|
| Sales | Sales Representative | Yes | 24 | 2,513 | 66.67% |
| Research & Development | Laboratory Technician | Yes | 62 | 3,370 | 50.00% |
| Human Resources | Human Resources | Yes | 13 | 4,335 | 38.46% |

### Business Insight

Sales representatives working overtime recorded the highest attrition rate among the qualifying employee segments, at 66.67%.

Laboratory technicians working overtime recorded an attrition rate of 50%, with a larger segment of 62 employees.

These findings demonstrate the value of combining multiple workforce characteristics instead of examining each factor 
independently.

### Recommendation

Prioritize further investigation into workload, compensation, staffing and career development challenges within these
job roles.

The analysis excludes employee segments containing fewer than 10 records to reduce the influence of extremely small groups.
However, the remaining sample sizes still require cautious interpretation.

## 11. Prioritized HR Action Plan

| Priority | Focus Area | Proposed Action | KPI to Monitor |
|---|---|---|---|
| High | Overtime management | Review staffing and workload distribution | Overtime hours and attrition |
| High | Compensation | Evaluate lower-income salary bands | Attrition by salary band |
| High | High-attrition job roles | Conduct targeted employee feedback sessions | Job-role attrition rate |
| Medium | Work-life balance | Evaluate scheduling and flexibility | Work-life balance scores |
| Medium | Employee engagement | Conduct surveys and stay interviews | Job satisfaction scores |
| Medium | Career development | Review training and internal mobility | Internal promotion and retention rates |

These priorities are proposed based on descriptive findings and should be validated before implementation.

## 12. Analytical Limitations

- The dataset is fictional and intended for analytical practice.
- Observed relationships do not establish causation.
- Employee characteristics may overlap and influence one another.
- The dataset does not provide a defined reporting period for calculating annual employee turnover.
- Smaller employee segments may produce less reliable percentages.
- The analysis does not establish statistical significance or predict individual employee resignations.
- The proposed HR recommendations have not been implemented or evaluated.

## 13. Conclusion

The analysis demonstrates how SQL can be used to identify workforce patterns and support business decision-making.

Overtime, lower compensation, poor work-life balance and specific job-role combinations were associated with elevated 
employee attrition.

The most notable findings include a 66.67% attrition rate among sales representatives working overtime, a 5.07-fold 
difference between the lowest and highest salary bands,
and a 2.92-fold difference between employees working overtime and those who did not.

These insights provide a foundation for further HR investigation, workforce planning and evidence-based employee retention 
strategies.
