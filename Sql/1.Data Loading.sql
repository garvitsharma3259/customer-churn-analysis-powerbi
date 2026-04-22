CREATE DATABASE Bank_churn;

USE Bank_churn;
/*
Project: Bank Customer Churn Analysis
Script: 01_data_loading.sql
Description: Create table and load raw churn dataset into SQL Server
Dataset: Bank Customer Churn Dataset

Steps:
1. Create table
2. Bulk insert data
3. Validate row count
*/

--===========================================
--Creating Table (bank_churn)
--===========================================

CREATE TABLE bank_churn (
    RowNumber INT,
    CustomerId BIGINT,
    Surname VARCHAR(100),
    CreditScore INT,
    Geography VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    Tenure INT,
    Balance DECIMAL(15,2),
    NumOfProducts INT,
    HasCrCard INT,
    IsActiveMember INT,
    EstimatedSalary DECIMAL(15,2),
    Exited INT
);

--===========================================
-- Inserting Data Using (Bulk Insert)
--===========================================

BULK INSERT bank_churn
FROM 'C:\Users\hp\OneDrive\Documents\Project\Churn_Modelling.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK,
    FORMAT = 'CSV'
);
--===========================================
-- Data Validation
--===========================================

-- Check rows
SELECT COUNT(*) FROM bank_churn;

-- Preview data
SELECT TOP 100 * FROM bank_churn;

