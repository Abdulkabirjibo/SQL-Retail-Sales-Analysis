# Retail Sales Analysis Using SQL Server

## 1. Project Overview

This project uses Microsoft SQL Server to explore retail transaction data and answer practical business questions.

The analysis focuses on sales performance, product categories, customer purchasing patterns, monthly revenue, and transaction timing. SQL is used to inspect the dataset, clean selected data-quality issues, summarize records, and produce results that can support business discussions.

## 2. Project Objectives

- Inspect the structure and completeness of the retail sales dataset.
- Identify missing values and standardize gender values.
- Measure sales and transaction activity by product category and customer group.
- Identify high-value transactions and top-spending customers.
- Determine the best-selling month in each year.
- Summarize transaction activity by time-of-day shift.

## 3. Tools Used

- **Microsoft SQL Server:** Data querying, cleaning, and analysis.
- **SQL Server Management Studio (SSMS):** Writing and executing SQL queries.

## 4. Dataset Description

The project uses a retail sales dataset containing transaction-level information. Each row represents a recorded sales transaction, identified by `transaction_id`.

The dataset contains the following columns:

| Column | Description |
|---|---|
| transaction_id | Unique identifier for each transaction (Primary Key). |
| sale_date | Date on which the transaction took place. |
| sale_time | Time at which the transaction took place. |
| customer_id | Identifier for the customer associated with the transaction. |
| gender | Customer gender (Male/Female). |
| age | Customer age. |
| category | Product category, such as Clothing, Beauty, and Electronics. |
| price_per_unit | Price charged for one unit of the product. |
| quantity | Number of units recorded in the transaction. |
| cogs | Cost of goods sold. |
| total_sale | Total sale amount recorded for the transaction. |

## 5. Data Inspection and Cleaning

The data-cleaning process focused on identifying missing information and improving consistency in selected fields.

The following steps were performed:

**1. Data Inspection**
- Retrieved records from the retail sales table.
- Checked the number of distinct transaction IDs.
- Reviewed the dataset structure and contents.

**2. Identification of Missing Values**
- Checked for NULL values across transaction ID, sale date, sale time, customer ID, gender, age, category, price per unit, quantity, COGS, and total sale.
- Checked for blank values in gender and category.

**3. Removal of Incomplete Records**
- Identified records containing NULL values in selected fields.
- Used DELETE statements to remove records with missing values.

**4. Gender Standardization**
- Standardized gender values from M to Male.
- Standardized gender values from F to Female.

**5. Text Cleaning**
- Used trimming operations to address surrounding spaces in text fields.

## 6. SQL Concepts and Techniques Used

The project demonstrates the application of the following SQL concepts:

- SELECT and SELECT DISTINCT
- WHERE clause
- IS NULL
- DELETE statement
- UPDATE statement
- TRIM function
- GROUP BY
- ORDER BY
- TOP
- COUNT()
- COUNT(DISTINCT)
- SUM()
- AVG()
- DATEPART()
- DATENAME()
- CASE statement
- Subqueries
- Aggregate functions and filtering

## 7. Business Questions and SQL Analysis

The analysis addresses ten business questions.

**Question 1: Retrieve all sales transactions recorded on November 5, 2022.**

Business Purpose: Retrieve all transaction records for a specific date.

Finding: The displayed query result contains 11 transactions.

**Question 2: Identify Clothing transactions with quantity greater than the stated threshold in November 2022.**

Business Purpose: Examine larger-quantity Clothing transactions during November 2022.

Note: The written question specifies quantity greater than 2, while the SQL query shown uses quantity greater than 10. This discrepancy should be resolved in the final SQL script.

**Question 3: Calculate total sales revenue and transaction count for each product category.**

Business Purpose: Compare the sales contribution and recorded transaction count for each product category.

Results:

| Category | Total Sales | Transactions |
|---|---:|---:|
| Clothing | 311,070 | 701 |
| Electronics | 313,810 | 684 |
| Beauty | 286,840 | 612 |

**Question 4: Find the average age of customers who purchased products from the Beauty category.**

Business Purpose: Calculate the average recorded age among customers associated with Beauty transactions.

Finding: The reported average age is 40.

**Question 5: Identify transactions where total sales exceeded 1,000.**

Business Purpose: Identify high-value transactions above the 1,000 threshold.

Finding: The displayed query result contains 306 transactions.

**Question 6: Calculate the number of transactions made by each gender in each product category.**

Business Purpose: Compare transaction activity across gender and product category.

Results:

| Category | Gender | Transactions |
|---|---|---:|
| Electronics | Female | 354 |
| Clothing | Male | 353 |
| Clothing | Female | 348 |
| Electronics | Male | 330 |
| Beauty | Female | 316 |
| Beauty | Male | 296 |

**Question 7: Identify the best-selling month in each year based on total sales.**

Business Purpose: Aggregate monthly sales and identify the month with the highest total sales within each year.

Findings:
- 2022: December recorded the highest monthly sales of 72,880.
- 2023: December recorded the highest monthly sales of 69,145.

**Question 8: Identify the top five customers based on their total sales.**

Business Purpose: Identify the five customers associated with the highest cumulative sales amount.

Results:

| Customer ID | Total Sales |
|---|---:|
| 3 | 38,440 |
| 1 | 30,750 |
| 5 | 30,405 |
| 2 | 25,295 |
| 4 | 23,580 |

**Question 9: Calculate the number of unique customers who purchased products from each category.**

Business Purpose: Understand how many distinct customers purchased from each product category.

Results:

| Category | Unique Customers |
|---|---:|
| Clothing | 149 |
| Electronics | 144 |
| Beauty | 141 |

**Question 10: Categorize transactions based on the time of day.**

Business Purpose: Summarize when transactions occur using Morning, Afternoon, and Evening time ranges.

Results:

| Shift | Transactions |
|---|---:|
| Evening | 1,062 |
| Morning | 558 |
| Afternoon | 377 |

## 8. Key Findings

The analysis revealed the following:

- Electronics generated the highest total sales revenue of 313,810.
- Clothing recorded the highest transaction volume, with 701 transactions.
- Beauty customers had an average recorded age of 40.
- A total of 306 transactions exceeded the 1,000 sales threshold.
- December was the best-selling month in both 2022 and 2023.
- Customer ID 3 recorded the highest cumulative sales among the top five customers, with 38,440.
- Clothing had the highest number of unique customers, with 149.
- Evening recorded the highest transaction activity, with 1,062 transactions.

## 9. Business Value

The analysis provides useful insights into retail sales performance and customer purchasing activities.

The findings can support business discussions in the following areas:

- **Sales Performance:** Comparing revenue and transaction volumes across product categories.
- **Customer Analysis:** Understanding customer distribution and identifying top-spending customers.
- **Product Category Performance:** Identifying categories with higher sales contributions and transaction activity.
- **High-Value Transactions:** Identifying transactions with sales above a defined threshold.
- **Sales Trends:** Understanding monthly sales performance across different years.
- **Transaction Timing:** Identifying periods with higher transaction activity.

## 10. Conclusion

This project demonstrates the use of Microsoft SQL Server to inspect, clean, analyze, and extract meaningful insights from retail transaction data.

Through ten business questions, the analysis explores product category performance, customer purchasing patterns, high-value transactions, monthly sales performance, and transaction timing.

The project highlights the importance of SQL in transforming raw transaction data into structured information that can support business analysis and decision-making.

---

