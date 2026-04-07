-- ============================================
-- HR Operations Attrition Analysis
-- Dataset: IBM HR Analytics Employee Attrition
-- Tool: Google BigQuery
-- Author: Zak Waugh
-- Date: April 2026
-- ============================================
-- Context: Analysis of 1,470 employee records
-- to identify key drivers of attrition across
-- departments, roles, tenure, and compensation.
-- ============================================


-- ============================================
-- SECTION 1: EXPLORATION
-- ============================================

-- Total headcount
SELECT COUNT(*) AS total_employees
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`;

-- Overall attrition rate
SELECT 
  COUNT(*) AS total_employees,
  SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS employees_left,
  ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_rate_pct
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`;

-- Attrition by department
SELECT 
  Department,
  COUNT(*) AS headcount,
  SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS employees_left,
  ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`
GROUP BY Department
ORDER BY attrition_pct DESC;


-- ============================================
-- SECTION 2: CORE ANALYSIS
-- ============================================

-- Tenure patterns: when do people leave?
SELECT 
  YearsAtCompany,
  COUNT(*) AS employees,
  SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS employees_left,
  ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;

-- Job role breakdown
SELECT 
  JobRole,
  COUNT(*) AS headcount,
  ROUND(AVG(MonthlyIncome), 0) AS avg_salary,
  SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS employees_left,
  ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`
GROUP BY JobRole
ORDER BY attrition_pct DESC;


-- ============================================
-- SECTION 3: INTERMEDIATE ANALYSIS
-- ============================================

-- Overtime impact on attrition
SELECT 
  OverTime,
  COUNT(*) AS employees,
  SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS employees_left,
  ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`
GROUP BY OverTime;

-- Compensation equity: are high performers paid fairly?
SELECT 
  PerformanceRating,
  ROUND(AVG(MonthlyIncome), 0) AS avg_income,
  COUNT(*) AS employees,
  SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS employees_left,
  ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`
GROUP BY PerformanceRating
ORDER BY PerformanceRating DESC;

-- Flight risk profile: who is most likely to leave?
SELECT 
  JobRole,
  Department,
  ROUND(AVG(JobSatisfaction), 2) AS avg_satisfaction,
  ROUND(AVG(WorkLifeBalance), 2) AS avg_wlb,
  ROUND(AVG(MonthlyIncome), 0) AS avg_income,
  ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM `hr-analytics-portfolio-zw.hr_analytics.employee_attrition`
GROUP BY JobRole, Department
HAVING COUNT(*) > 10
ORDER BY attrition_pct DESC
LIMIT 10;