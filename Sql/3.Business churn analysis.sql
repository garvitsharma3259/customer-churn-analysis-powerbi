/*
Project: Bank Customer Churn Analysis
Script: 03_churn_analysis.sql
Description: Perform customer churn segmentation and KPI analysis

Analysis Includes:
1. Overall churn rate
2. Churn by geography
3. Churn by gender
4. Churn by age group
5. Churn by credit score
6. Churn by balance
7. Churn by activity status
8. Churn by number of products
9. High-risk customer identification
*/


--1. Overall Churn Rate
SELECT 
COUNT(*) AS total_customers,
SUM(Exited) AS churned_customers,
ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate
FROM bank_churn;

--2. Churn by Geography
SELECT 
Geography,
COUNT(*) AS total_customers,
SUM(Exited) AS churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) AS churn_rate
FROM bank_churn
GROUP BY Geography
ORDER BY churn_rate DESC;

--3. Churn by Gender
SELECT 
Gender,
COUNT(*) AS total_customers,
SUM(Exited) AS churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) AS churn_rate
FROM bank_churn
GROUP BY Gender;

--4. Churn by Age Group
SELECT 
CASE 
WHEN Age < 30 THEN 'Under 30'
WHEN Age BETWEEN 30 AND 50 THEN '30-50'
ELSE '50+'
END AS age_group,
COUNT(*) AS total_customers,
SUM(Exited) AS churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) AS churn_rate
FROM bank_churn
GROUP BY 
CASE 
WHEN Age < 30 THEN 'Under 30'
WHEN Age BETWEEN 30 AND 50 THEN '30-50'
ELSE '50+'
END
ORDER BY churn_rate DESC;

--5. Churn by Credit Score Group
SELECT 
CASE 
WHEN CreditScore < 500 THEN 'Low'
WHEN CreditScore BETWEEN 500 AND 700 THEN 'Medium'
ELSE 'High'
END AS credit_group,
COUNT(*) AS total_customers,
SUM(Exited) AS churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) AS churn_rate
FROM bank_churn
GROUP BY 
CASE 
WHEN CreditScore < 500 THEN 'Low'
WHEN CreditScore BETWEEN 500 AND 700 THEN 'Medium'
ELSE 'High'
END
ORDER BY churn_rate DESC;

--6. Churn by Balance Group
SELECT 
CASE 
WHEN Balance = 0 THEN 'Zero Balance'
WHEN Balance < 100000 THEN 'Low Balance'
ELSE 'High Balance'
END AS balance_group,
COUNT(*) AS total_customers,
SUM(Exited) AS churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) AS churn_rate
FROM bank_churn
GROUP BY 
CASE 
WHEN Balance = 0 THEN 'Zero Balance'
WHEN Balance < 100000 THEN 'Low Balance'
ELSE 'High Balance'
END
ORDER BY churn_rate DESC;

--7. Churn by Active Status
SELECT 
IsActiveMember,
COUNT(*) AS total_customers,
SUM(Exited) AS churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) AS churn_rate
FROM bank_churn
GROUP BY IsActiveMember;

--8. Churn by Number of Products
SELECT 
NumOfProducts,
COUNT(*) AS total_customers,
SUM(Exited) AS churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) AS churn_rate
FROM bank_churn
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

--9. High Risk Customers
SELECT *
FROM bank_churn
WHERE 
IsActiveMember = 0
AND NumOfProducts = 1
AND Age > 40
AND Balance > 100000;