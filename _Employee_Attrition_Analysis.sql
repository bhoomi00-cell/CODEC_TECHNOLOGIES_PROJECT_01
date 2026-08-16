-- EMPLOYEE ATTRITION ANALYSIS - SQL EXPLORATION
-- Dataset: IBM HR Analytics (1470 employees)

-- STEP 1: DATABASE SETUP

CREATE DATABASE hr_attrition;
USE hr_attrition;

-- Data imported via Table Data Import Wizard (CSV -> employees table)


-- STEP 2: DATA VALIDATION
-- Confirm import worked correctly (should be 1470 rows)

SELECT COUNT(*) FROM employees;
SELECT * FROM employees LIMIT 5;

-- Fix: CSV had a BOM (byte order mark) character attached to the
-- first column name, importing it as "ï»¿Age" instead of "Age"

ALTER TABLE employees CHANGE `ï»¿Age` `Age` INT;

DESCRIBE employees;


-- QUESTION 1: Attrition rate by Department

SELECT Department, COUNT(*) AS total_employees
FROM employees
GROUP BY Department;

SELECT Department,
		SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS yes_count, 
        COUNT(*) AS total_count,  
        ROUND((SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*))*100, 2) AS percentage
FROM employees 
GROUP BY Department;

-- Insight: Sales (20.63%) and HR (19.05%) run higher attrition than
-- R&D (13.84%). HR's sample size (63) is small, so its rate is less stable.


-- QUESTION 2: Attrition rate by Overtime status

SELECT OverTime FROM employees;

SELECT OverTime, 
		SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS yes_count,
        COUNT(*) AS total_count,
        ROUND((SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*))*100, 2) AS percentage
FROM employees 
GROUP BY OverTime;

-- Insight: Overtime = Yes -> 30.53% attrition vs No -> 10.44%. ~3x higher.


-- Follow-up: is Department's effect just a side-effect of Overtime,
-- or does Department carry independent risk? Check Overtime % by Department.

SELECT Department, 
		SUM(CASE WHEN OverTime = 'Yes' THEN 1 ELSE 0 END) AS yes_count, 
        COUNT(*) AS total_count, 
        ROUND((SUM(CASE WHEN OverTime = 'Yes' THEN 1 ELSE 0 END)/COUNT(*))*100, 2) AS percentage
FROM employees 
GROUP BY Department;

-- Sales and R&D have almost identical overtime % (~28%), but very
-- different attrition rates -> Overtime alone doesn't explain it.

-- Combine Department + Overtime to isolate each factor's effect

SELECT Department, OverTime, 
		SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS yes_count, 
        COUNT(*) AS total_count,  
        ROUND((SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*))*100, 2) AS percentage
FROM employees 
GROUP BY Department, OverTime;

-- Insight: Even among No-Overtime employees only, Sales (13.84%) still
-- runs higher attrition than R&D (8.55%). Department and Overtime are
-- both independent, additive risk factors.


-- QUESTION 3: Income vs Attrition

SELECT Department, ROUND(AVG(MonthlyIncome),2) AS avg_m_income
FROM employees
GROUP BY Department;

-- Overall department average is misleading on its own (Sales looks
-- highest-paid) -- split by Attrition within each department instead.

SELECT Department, Attrition, ROUND(AVG(MonthlyIncome),2) AS avg_m_income
FROM employees
GROUP BY Department, Attrition;

-- Insight: Within every department, employees who left earned less
-- than those who stayed. Gap is widest in HR (₹7,346 vs ₹3,716,
-- almost double) -- income is associated with attrition, most
-- strongly in HR.