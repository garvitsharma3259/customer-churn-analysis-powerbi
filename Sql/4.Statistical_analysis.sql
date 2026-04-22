/*
Project: Bank Customer Churn Analysis
Script: 04_statistical_analysis.sql
Description: Advanced SQL using CTE, Window Functions and Statistical Analysis

Analysis Includes:
1. CTE churn calculation
2. Window function ranking
3. Statistical comparison (churn vs retained)
4. Risk segmentation
5. Churn contribution analysis
6. Percentile ranking
*/

--1. CTE — Churn Rate by Geography
WITH churn_cte AS (
    SELECT 
        Geography,
        COUNT(*) total_customers,
        SUM(Exited) churned_customers
    FROM bank_churn
    GROUP BY Geography
)

SELECT *,
ROUND(100.0 * churned_customers / total_customers,2) AS churn_rate
FROM churn_cte
ORDER BY churn_rate DESC;

--2. Window Function — Rank Churn Segments
WITH churn_cte AS (
SELECT 
Geography,
COUNT(*) total,
SUM(Exited) churned,
100.0 * SUM(Exited)/COUNT(*) churn_rate
FROM bank_churn
GROUP BY Geography
)

SELECT *,
RANK() OVER (ORDER BY churn_rate DESC) churn_rank
FROM churn_cte;

--3. Statistical Comparison — Avg Age (Churn vs Retained)
SELECT 
Exited,
AVG(Age) avg_age,
AVG(Balance) avg_balance,
AVG(CreditScore) avg_credit_score
FROM bank_churn
GROUP BY Exited;




--4. Window Function — Compare Balance to Group Average
SELECT 
CustomerId,
Balance,
Exited,
AVG(Balance) OVER(PARTITION BY Exited) avg_balance_group
FROM bank_churn;



--5. CTE — Risk Segmentation
WITH risk_cte AS (
SELECT *,
CASE 
WHEN IsActiveMember = 0 
AND NumOfProducts = 1 
AND Balance > 100000 THEN 'High Risk'
WHEN IsActiveMember = 0 THEN 'Medium Risk'
ELSE 'Low Risk'
END AS risk_level
FROM bank_churn
)

SELECT 
risk_level,
COUNT(*) total_customers,
SUM(Exited) churned,
ROUND(100.0 * SUM(Exited)/COUNT(*),2) churn_rate
FROM risk_cte
GROUP BY risk_level
ORDER BY churn_rate DESC;

--6. Window Function — Churn Contribution %
SELECT 
Geography,
COUNT(*) total,
SUM(Exited) churned,
ROUND(
100.0 * SUM(Exited) / SUM(SUM(Exited)) OVER()
,2) churn_contribution_pct
FROM bank_churn
GROUP BY Geography;

--7. Percentile Ranking 
SELECT 
CustomerId,
Balance,
PERCENT_RANK() OVER (ORDER BY Balance) balance_percentile
FROM bank_churn;