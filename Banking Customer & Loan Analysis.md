# BANKING CUSTOMER & LOAN ANALYTICS
### End-to-End Data Analytics Project

---

# 1. INTRODUCTION

Banking Customer & Loan Analytics is a data analytics project designed to analyze customer information and loan application records to generate meaningful business insights.

The project focuses on understanding customer demographics, loan applications, approval and rejection trends, loan types, outstanding balances, and payment behaviour.

Using Python, MySQL, Microsoft Excel, and Power BI, the project follows an end-to-end data analytics workflow, starting from raw data collection and cleaning to SQL analysis and interactive dashboard development.

The main purpose is to help banking businesses understand customer patterns, evaluate loan performance, and make better data-driven decisions.

# 2. PROBLEM STATEMENT

Banks handle large amounts of customer and loan-related information. Analyzing this information manually can make it difficult to identify important trends and business opportunities.

The main problems addressed by this project are:

- Understanding customer demographics and financial information.
- Identifying loan application and approval trends.
- Analyzing rejected, approved, and under-review loan applications.
- Understanding loan distribution across different loan categories.
- Monitoring outstanding loan amounts.
- Analyzing payment status and loan performance.
- Presenting important information through interactive dashboards.

This project uses data analytics techniques to organize and analyze banking information and provide useful insights.

# 3. PROJECT OBJECTIVES

The major objectives are:

1. Analyze customer demographic information.
2. Understand customer employment and income distribution.
3. Calculate total loan applications and approval rates.
4. Identify the most popular loan categories.
5. Analyze approved loan amounts and outstanding balances.
6. Understand loan payment status.
7. Compare customer information with loan application records.
8. Develop interactive Excel and Power BI dashboards.
9. Generate meaningful business insights through SQL and Python.

# 4. DATASET DESCRIPTION

The project uses two synthetic CSV datasets.

### 4.1 Customer Dataset

File names:
- customers_raw.csv
- customers_cleaned.csv

Total Records: 500

Total Columns: 9

| Column Name | Description |
|---|---|
| Customer_ID | Unique customer identification |
| Customer_Name | Customer name |
| Age | Customer age |
| Gender | Customer gender |
| City | Customer location |
| Employment_Status | Customer employment category |
| Annual_Income_INR | Annual income in Indian rupees |
| Education_Level | Customer education qualification |
| Customer_Since | Date when customer relationship began |

### 4.2 Loan Dataset

File names:
- loans_raw.csv
- loans_cleaned.csv

Total Records: 500

Total Columns: 12

| Column Name | Description |
|---|---|
| Loan_ID | Unique loan identification |
| Customer_ID | Customer reference ID |
| Application_Date | Loan application date |
| Loan_Type | Type of loan |
| Loan_Amount_INR | Loan amount in INR |
| Interest_Rate_Pct | Interest rate percentage |
| Loan_Term_Months | Loan duration in months |
| Monthly_EMI_INR | Monthly instalment amount |
| Loan_Status | Approved, Rejected, or Under Review |
| Disbursement_Date | Loan disbursement date |
| Outstanding_Amount_INR | Remaining loan balance |
| Payment_Status | Loan payment status |

### Dataset Note

The project uses synthetic data created for educational and analytical purposes. It does not contain actual banking customer records.

# 5. TOOLS AND TECHNOLOGIES

| Technology | Purpose |
|---|---|
| Python | Data cleaning and exploration |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Python development |
| MySQL | Database management and SQL analysis |
| Microsoft Excel | Data analysis and dashboard creation |
| Microsoft Power BI | Interactive dashboard development |
| GitHub | Project hosting and version control |

# 6. PROJECT METHODOLOGY

The project follows these major stages:

### Phase 1: Data Collection

- Collected customer information in CSV format.
- Collected loan application information in CSV format.
- Imported both datasets into Python.
- Examined the dataset structure and column names.

### Phase 2: Data Exploration

Performed initial data exploration using Python.

Activities included:

- Displaying the first few records.
- Checking dataset dimensions.
- Understanding column data types.
- Identifying missing values.
- Checking duplicate records.
- Generating descriptive statistics.

Libraries used:
- Pandas
- NumPy

### Phase 3: Data Cleaning

Performed data cleaning to improve dataset consistency.

Activities included:

- Removing duplicate loan records.
- Removing unnecessary spaces from column names.
- Standardizing employment status values.
- Standardizing loan type values.
- Preparing date columns for analysis.
- Checking missing values.
- Saving raw and cleaned datasets separately.

Important note: Some missing loan-related values are expected because rejected or under-review applications do not necessarily have approved loan amounts, disbursement dates, or payment information.

These values should not automatically be replaced with zero.

### Phase 4: SQL Analysis

Imported the customer and loan datasets into MySQL for analytical queries.

The SQL analysis covers the following areas:

**1. Database Verification**
- Checking available tables.
- Counting customers.
- Counting loan applications.

**2. Loan Application Analysis**
- Total loan applications.
- Applications by loan status.
- Loan approval percentage.
- Total approved loan amount.
- Average approved loan amount.

**3. Loan Type Analysis**
- Applications by loan type.
- Approved loans by loan type.
- Total approved amount by loan category.

**4. Customer Analysis**
- Customers by city.
- Customers by employment status.
- Average annual income.
- Customer distribution by gender.

**5. Customer and Loan Analysis**
- Combining customer and loan information using INNER JOIN.
- Analyzing customer loan details.

**6. Outstanding Loan Analysis**
- Total outstanding loan amount.
- Outstanding amount by loan type.

**7. Payment Status Analysis**
- Payment status distribution for approved loans.

**8. Interest Rate Analysis**
- Average interest rate by loan type.

**9. Customer Age Analysis**
- Customer distribution across different age groups.

**10. Final Business Summary**
- Total customers.
- Total loan applications.
- Approved loans.
- Rejected loans.
- Approval rate.
- Total approved loan amount.
- Total outstanding amount.

# 7. EXCEL DASHBOARD DEVELOPMENT

Microsoft Excel was used to organize and visualize banking customer and loan information.

The dashboard focuses on presenting important banking performance indicators and analytical summaries.

### Recommended KPI Cards

- Total Customers
- Total Loan Applications
- Approved Loans
- Rejected Loans
- Loan Approval Rate
- Total Approved Loan Amount
- Outstanding Loan Amount

### Recommended Visualizations

- Customer distribution by gender.
- Loan applications by loan status.
- Loan applications by loan type.
- Customer distribution by city.
- Loan amount analysis.
- Outstanding amount analysis.

### Interactive Filters

- Gender
- City
- Loan Type
- Loan Status

# 8. POWER BI DASHBOARD DEVELOPMENT

Microsoft Power BI was used to develop an interactive banking analytics dashboard.

The dashboard helps users explore loan and customer information through visual representations.

### Key Performance Indicators

1. Total Customers
2. Total Loan Applications
3. Approved Loans
4. Rejected Loans
5. Loan Approval Rate
6. Total Approved Loan Amount
7. Total Outstanding Amount

### Dashboard Visualizations

- Loan applications by status.
- Loan applications by loan type.
- Customer distribution by gender.
- Customer distribution by city.
- Approved loan amount by loan type.
- Outstanding amount by payment status.

### Interactive Slicers

- Gender
- City
- Loan Type
- Loan Status
- Employment Status

These filters allow users to explore different customer and loan categories.

# 9. KEY PERFORMANCE INDICATORS (KPIs)

The following KPIs are used to measure banking performance.

| KPI | Calculation |
|---|---|
| Total Customers | Count of unique Customer_ID |
| Total Applications | Count of Loan_ID |
| Approved Loans | Count of applications with Approved status |
| Rejected Loans | Count of applications with Rejected status |
| Approval Rate | Approved Loans / Total Applications × 100 |
| Average Loan Amount | Average approved loan amount |
| Total Approved Amount | Sum of approved loan amounts |
| Outstanding Amount | Sum of outstanding amounts for approved loans |

# 10. BUSINESS QUESTIONS

This project aims to answer important banking-related business questions.

1. How many customers are registered in the banking system?
2. How many total loan applications have been received?
3. What percentage of loan applications are approved?
4. Which loan category receives the highest number of applications?
5. Which cities have the highest number of customers?
6. What is the average annual customer income?
7. Which employment category has the highest customer count?
8. What is the total approved loan amount?
9. What is the total outstanding loan balance?
10. How are approved loans distributed across different payment statuses?
11. Which loan categories have higher average interest rates?
12. How are customers distributed across different age groups?

# 11. BUSINESS INSIGHTS AND APPLICATIONS

The analysis can help banking businesses:

- Understand customer demographics and financial backgrounds.
- Identify popular loan categories.
- Monitor loan approval and rejection patterns.
- Compare customer distribution across different cities.
- Understand outstanding loan balances.
- Monitor payment performance.
- Identify customer segments for better banking services.
- Improve business planning through data-driven decisions.

Note: Final numerical findings should be added after validating the results from the SQL queries and dashboards.

# 12. PROJECT WORKFLOW

The complete project follows this workflow:

Raw Customer Dataset + Raw Loan Dataset
                 |
                 ▼
        Python Data Exploration
                 |
                 ▼
          Data Cleaning
                 |
                 ▼
       Cleaned CSV Datasets
                 |
                 ▼
          MySQL Database
                 |
                 ▼
          SQL Analysis
                 |
                 ▼
       Excel Dashboard
                 |
                 ▼
       Power BI Dashboard
                 |
                 ▼
         Business Insights
                 |
                 ▼
        Data-Driven Decisions

# 13. PROJECT DELIVERABLES

The final project contains:

1. Raw customer dataset.
2. Raw loan dataset.
3. Cleaned customer dataset.
4. Cleaned loan dataset.
5. Data dictionary.
6. Python Jupyter Notebook.
7. MySQL analytical queries.
8. Microsoft Excel dashboard.
9. Power BI dashboard.
10. Dashboard screenshots.
11. Project documentation.
12. GitHub README file.

# 14. LIMITATIONS

- The dataset contains synthetic banking information.
- The analysis is based on the available 500 customer and 500 loan records.
- The project does not connect to a real banking management system.
- The findings are limited to the available dataset columns.
- The analysis does not represent actual banking industry performance.

# 15. FUTURE ENHANCEMENTS

The project can be extended with:

- Predictive loan approval analysis using Machine Learning.
- Customer credit risk segmentation.
- Loan default prediction.
- Customer lifetime value analysis.
- Advanced financial performance reporting.
- Automated dashboard refresh.
- More detailed customer segmentation.

# 16. CONCLUSION

The Banking Customer & Loan Analytics project demonstrates an end-to-end data analytics process using Python, MySQL, Microsoft Excel, and Power BI.

It provides an organized approach to exploring customer demographics, loan application trends, approval rates, and outstanding loan balances.

Through data cleaning, SQL queries, and interactive dashboards, the project converts raw banking information into meaningful business insights.

This project helped develop practical skills in data cleaning, exploratory data analysis, SQL querying, dashboard development, and business analysis.

# 17. AUTHOR

**Rima Gajjar**

Aspiring Data Analyst

Technical Skills:
Python | SQL | MySQL | Excel | Power BI | Data Analytics

Project: Banking Customer & Loan Analytics