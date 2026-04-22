/*
Project: Bank Customer Churn Analysis
Script: 02_data_cleaning.sql
Description: Perform data validation and cleaning checks

Checks Performed:
1. Null value check
2. Duplicate check
3. Data distribution validation
4. Outlier detection
5. Category validation
6. Remove unnecessary columns
*/

-- Check Null Values

SELECT 
SUM(CASE WHEN CreditScore IS NULL THEN 1 ELSE 0 END) CreditScore_nulls,
SUM(CASE WHEN Geography IS NULL THEN 1 ELSE 0 END) Geography_nulls,
SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) Gender_nulls,
SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) Age_nulls,
SUM(CASE WHEN Balance IS NULL THEN 1 ELSE 0 END) Balance_nulls,
SUM(CASE WHEN EstimatedSalary IS NULL THEN 1 ELSE 0 END) Salary_nulls
FROM bank_churn;


--Check Duplicates

SELECT CustomerId, COUNT(*)
FROM bank_churn
GROUP BY CustomerId
HAVING COUNT(*) > 1;

-- Check Data Distribution
SELECT Exited, COUNT(*) 
FROM bank_churn
GROUP BY Exited;

--Check Outliers (Age)
SELECT MIN(Age), MAX(Age)
FROM bank_churn;

--Check Outliers (Balance)
SELECT MIN(Balance), MAX(Balance)
FROM bank_churn;

--Check Categorical Values
SELECT DISTINCT Geography FROM bank_churn;

SELECT DISTINCT Gender FROM bank_churn;


--Drop Useless Columns (Important)
ALTER TABLE bank_churn
DROP COLUMN RowNumber, Surname;