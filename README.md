# HR Operations Attrition Analysis

## Overview
As an operations professional with 12+ years of experience, I analyzed employee attrition patterns across a 1,470-person organization to identify the key drivers of turnover and provide actionable recommendations for retention.

This project was built using SQL in Google BigQuery on the IBM HR Analytics Employee Attrition dataset sourced from Kaggle.

---

## Business Questions
- What is the overall attrition rate and how does it compare to industry benchmarks?
- Which departments and roles are most at risk?
- When in the employee lifecycle does attrition peak?
- What is driving people to leave — culture, compensation, or workload?

---

## Tools Used
- Google BigQuery (SQL)
- IBM HR Analytics Employee Attrition Dataset — [Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- GitHub

---

## Key Findings

**1. Overall attrition is 16.1% — above the 10-12% industry benchmark**
1 in 6 employees left the organization, signaling a systemic retention problem rather than isolated incidents.

**2. Sales and HR departments are the most affected**
- Sales: 20.6% attrition
- Human Resources: 19.0% attrition
- Research & Development: 13.8% attrition

**3. The first 2 years are the danger zone**
Attrition at Year 0 is 36.4% and Year 1 is 34.5% — more than 1 in 3 employees leave before they are fully settled. This points to an onboarding and early tenure problem, not a long-term loyalty problem.

**4. Overtime workers leave at 3x the rate of non-overtime workers**
- Overtime: 30.5% attrition
- No overtime: 10.4% attrition

This represents a significant hidden cost — overtime spend is compounded by the replacement cost of burned out employees.

**5. Compensation is the primary driver of attrition — not satisfaction**
Job satisfaction and work-life balance scores are nearly identical across all roles. Income is the only variable that meaningfully separates high and low attrition roles:
- Sales Representative: $2,626/month → 39.8% attrition
- Research Director: $16,034/month → 2.5% attrition

**6. High performers are not being rewarded**
Performance Rating 4 employees earn less on average than Rating 3 employees ($6,314 vs $6,537), suggesting no meaningful pay differentiation for performance.

---

## Recommendations
1. **Invest in the first 12 months** — structured onboarding, 30/60/90 day check-ins, and early career development programs targeting Year 0-2 employees
2. **Review Sales Representative compensation** — the combination of lowest pay, highest overtime, and highest attrition points to a role that is structurally undervalued
3. **Audit overtime distribution** — identify which teams and managers are driving overtime and address workload allocation
4. **Introduce performance-based compensation** — current pay structure does not differentiate between standard and high performers, removing a key retention incentive

---

## Files
- `hr_attrition_analysis.sql` — all SQL queries organized by analysis section

---

## About Me
Operations professional with 12+ years of experience pivoting into data analytics. Google Data Analytics certified. Building a portfolio that bridges operational expertise with data-driven decision making.
