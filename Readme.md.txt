# Customer Churn Analysis Dashboard

**SQL | Power BI | DAX | Statistical Analysis**

---

# Project Overview

Customer churn is a major challenge for banks, as losing customers directly impacts revenue and long-term growth. This project analyzes customer behavior to identify churn drivers, detect high-risk customers, and provide actionable business recommendations using SQL and Power BI.

The dashboard provides an interactive view of customer churn patterns, segmentation, risk analysis, and statistical insights.

---

# Problem Statement

The bank is experiencing customer churn but lacks clarity on:

* Which customers are likely to churn
* What factors influence churn
* Which customer segments are high risk
* Which region contributes most to churn
* How customer behavior impacts churn
* How to reduce churn effectively

The objective is to build a data-driven dashboard to identify churn drivers and support retention strategies.

---

# Solution Approach

## 1. Data Preparation (SQL)

* Data cleaning and validation
* Null value checks
* Duplicate validation
* Outlier analysis
* Customer segmentation
* Risk classification logic

## 2. Data Modeling (Power BI)

Created calculated columns:

* Age Group
* Balance Group
* Credit Score Group
* Risk Level

Created measures:

* Total Customers
* Churned Customers
* Churn Rate %
* Retention Rate %
* Active Customer %
* High Risk Customers
* Average Balance
* Average Age
* Average Credit Score

---

# Dashboard Structure

## Page 1 — Customer Churn Executive Overview

This page provides high-level business KPIs and churn distribution.

Visuals:

* Total Customers KPI
* Churn Rate %
* Retention Rate %
* Active Customer %
* High Risk Customers
* Churn by Geography
* Churn by Age Group
* Churn by Products
* Churn by Gender
* Active vs Inactive Customers

Purpose:
Provide overall churn performance and segment overview.

---

## Page 2 — Customer Behavior & Churn Drivers

This page identifies behavioral factors influencing churn.

Visuals:

* Credit Score vs Churn (Line Chart)
* Products vs Churn Distribution
* Activity vs Churn
* Balance vs Age Scatter Plot
* Decomposition Tree (Churn Drivers)

Purpose:
Understand customer behavior and churn patterns.

---

## Page 3 — Customer Risk Analysis

This page identifies high-risk customers and segmentation.

Visuals:

* Risk Segmentation Chart
* Risk vs Churn Distribution
* Risk by Geography
* Risk Scatter Plot
* High Risk Customer Table

Purpose:
Detect high-risk customers and prioritize retention.

---

## Page 4 — Statistical Insights

This page compares churned vs retained customers statistically.

Visuals:

* Statistical Comparison (Churned vs Retained)
* Correlation Scatter Plot
* Product Variation Analysis
* Statistical Heatmap Table

Purpose:
Provide statistical comparison and correlation insights.

---

# Key Insights

* Inactive customers show significantly higher churn
* Customers with only one product churn more
* High balance customers represent higher churn risk
* Certain regions contribute more to churn
* Customers aged 40+ show increased churn probability
* Medium and high risk segments require retention focus

---

# Business Recommendations

## 1. Re-engage Inactive Customers

Inactive customers have the highest churn rate.
Recommended actions:

* Email & SMS campaigns
* Rewards and cashback offers
* Personalized product recommendations
* Digital banking incentives

---

## 2. Increase Product Adoption

Customers with only one product are more likely to churn.
Recommended actions:

* Cross-sell credit cards
* Offer bundled banking services
* Provide multi-product discounts
* Promote investment products

---

## 3. Retain High Balance Customers

High balance customers represent high revenue loss if churned.
Recommended actions:

* Assign relationship managers
* Offer premium services
* Loyalty programs
* Priority customer support

---

## 4. Focus on High Churn Regions

Certain regions show higher churn contribution.
Recommended actions:

* Region-specific offers
* Local marketing campaigns
* Service improvement initiatives

---

## 5. Target High Risk Customers

High-risk customers identified using:

* Inactive status
* Single product ownership
* High balance

Recommended actions:

* Proactive retention campaigns
* Personalized outreach
* Targeted incentives
* Early churn detection

---

# Expected Business Impact

* Reduce customer churn
* Improve customer retention
* Increase customer lifetime value
* Protect high-value customers
* Enable data-driven decisions

---

# Tools & Technologies

* SQL Server
* Power BI
* DAX
* Data Modeling
* Statistical Analysis

---

# Project Structure

```
Customer-Churn-Analysis
│
├── Dashboard
│   └── Bank Churn Dashboard.pbix
│
├── Dataset
│   └── bank_churn.csv
│
├── SQL
│   ├── 01_data_loading.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_churn_analysis.sql
│   └── 04_statistical_analysis.sql
│
└── README.md
```

---

# Dashboard Preview

Page 1 — Executive Overview
Page 2 — Customer Behavior & Drivers
Page 3 — Risk Analysis
Page 4 — Statistical Insights

---

# Conclusion

This project provides an end-to-end customer churn analysis solution using SQL, Power BI, and statistical insights. The dashboard identifies churn drivers, segments customers by risk, and delivers actionable recommendations to improve customer retention and reduce revenue loss.
