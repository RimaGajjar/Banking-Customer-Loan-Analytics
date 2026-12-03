-- =====================================================
-- BANKING CUSTOMER AND LOAN ANALYTICS PROJECT
-- Tool: MySQL Workbench
-- Database: bankingloan_analytics
-- =====================================================

USE bankingloan_analytics;


-- 1. DATABASE VERIFICATION
SHOW TABLES;

SELECT COUNT(*) AS Total_Customers
FROM customers;

SELECT COUNT(*) AS Total_Loan_Applications
FROM loans;


-- 2. LOAN APPLICATION ANALYSIS

-- Total loan applications
SELECT COUNT(*) AS Total_Applications
FROM loans;

-- Applications by loan status
SELECT
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM loans
GROUP BY Loan_Status;

-- Loan approval rate
SELECT
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Approved' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS Approval_Rate_Percentage
FROM loans;

-- Total approved loan amount
SELECT
    SUM(Loan_Amount_INR) AS Total_Approved_Loan_Amount
FROM loans
WHERE Loan_Status = 'Approved';

-- Average approved loan amount
SELECT
    ROUND(AVG(Loan_Amount_INR), 2) AS Average_Loan_Amount
FROM loans
WHERE Loan_Status = 'Approved';


-- 3. LOAN TYPE ANALYSIS

-- Applications by loan type
SELECT
    Loan_Type,
    COUNT(*) AS Total_Applications
FROM loans
GROUP BY Loan_Type
ORDER BY Total_Applications DESC;

-- Approved loans by loan type
SELECT
    Loan_Type,
    COUNT(*) AS Approved_Loans,
    SUM(Loan_Amount_INR) AS Total_Approved_Amount
FROM loans
WHERE Loan_Status = 'Approved'
GROUP BY Loan_Type
ORDER BY Total_Approved_Amount DESC;


-- 4. CUSTOMER ANALYSIS

-- Customers by city
SELECT
    City,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY City
ORDER BY Total_Customers DESC;

-- Customers by employment status
SELECT
    Employment_Status,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Employment_Status;

-- Average annual income
SELECT
    ROUND(AVG(Annual_Income_INR), 2) AS Average_Annual_Income
FROM customers;

-- Customer distribution by gender
SELECT
    Gender,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Gender;


-- 5. CUSTOMER AND LOAN ANALYSIS (JOIN)

-- Customer loan details
SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    c.Employment_Status,
    c.Annual_Income_INR,
    l.Loan_ID,
    l.Loan_Type,
    l.Loan_Amount_INR,
    l.Loan_Status
FROM customers c
INNER JOIN loans l
ON c.Customer_ID = l.Customer_ID;


-- 6. OUTSTANDING LOAN ANALYSIS

-- Total outstanding amount
SELECT
    SUM(Outstanding_Amount_INR) AS Total_Outstanding_Amount
FROM loans
WHERE Loan_Status = 'Approved';

-- Outstanding amount by loan type
SELECT
    Loan_Type,
    SUM(Outstanding_Amount_INR) AS Total_Outstanding_Amount
FROM loans
WHERE Loan_Status = 'Approved'
GROUP BY Loan_Type
ORDER BY Total_Outstanding_Amount DESC;


-- 7. PAYMENT STATUS ANALYSIS

-- Payment status distribution
SELECT
    Payment_Status,
    COUNT(*) AS Total_Loans
FROM loans
WHERE Loan_Status = 'Approved'
GROUP BY Payment_Status;


-- 8. INTEREST RATE ANALYSIS

-- Average interest rate by loan type
SELECT
    Loan_Type,
    ROUND(AVG(Interest_Rate_Pct), 2) AS Average_Interest_Rate
FROM loans
WHERE Loan_Status = 'Approved'
GROUP BY Loan_Type;


-- 9. CUSTOMER AGE ANALYSIS

-- Customer distribution by age group
SELECT
    CASE
        WHEN Age < 25 THEN 'Below 25'
        WHEN Age BETWEEN 25 AND 35 THEN '25-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE 'Above 55'
    END AS Age_Group,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Age_Group
ORDER BY MIN(Age);


-- 10. FINAL BUSINESS SUMMARY

SELECT
    (SELECT COUNT(*) FROM customers) AS Total_Customers,

    (SELECT COUNT(*) FROM loans) AS Total_Applications,

    (SELECT COUNT(*)
     FROM loans
     WHERE Loan_Status = 'Approved') AS Approved_Loans,

    (SELECT COUNT(*)
     FROM loans
     WHERE Loan_Status = 'Rejected') AS Rejected_Loans,

    (SELECT ROUND(
        COUNT(CASE WHEN Loan_Status = 'Approved' THEN 1 END)
        * 100.0 / NULLIF(COUNT(*), 0), 2)
     FROM loans) AS Approval_Rate_Percentage,

    (SELECT SUM(Loan_Amount_INR)
     FROM loans
     WHERE Loan_Status = 'Approved') AS Total_Approved_Amount,

    (SELECT SUM(Outstanding_Amount_INR)
     FROM loans
     WHERE Loan_Status = 'Approved') AS Total_Outstanding_Amount;