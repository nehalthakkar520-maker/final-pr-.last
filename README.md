# Customer Churn Analysis Project

## 1. Project Overview

**Project Name:** Turning Losses into Loyalty – Analyzing Churn Risk in Subscription-Based Services

**Tools Used:**
- MySQL Workbench
- Power BI Desktop
- Power Query
- DAX
- CSV Dataset

**Objective:**

The objective of this project is to analyze customer subscription data, understand customer behavior, identify churn patterns, and create an interactive dashboard.

## 2. Dataset Description

**Dataset:** `CustomerSubscriptions.csv`

| Column | Description |
|---|---|
| CustomerID | Unique Customer ID |
| Name | Customer Name |
| Age | Customer Age |
| Gender | Customer Gender |
| SubscriptionType | Monthly, Quarterly, Yearly |
| SubscriptionDate | Subscription Start Date |
| LastLoginDate | Last Login Date |
| TotalSessions | Total Sessions |
| FeedbackScore | Customer Feedback Score |
| IsChurned | 1 = Churned, 0 = Active |

---

# Part A – SQL

## 3. Database Creation

Created database `ChurnAnalysisDB` using MySQL Workbench.

## 4. Table Creation

Created the `CustomerSubscriptions` table with appropriate columns and data types.

## 5. Data Import

Imported `CustomerSubscriptions.csv` into MySQL Workbench using Table Data Import Wizard.

## 6. SQL Data Analysis

Performed the following SQL analysis:

1. Active and Churned Customers by Subscription Type.
2. Average Feedback Score by Subscription Type and Gender.
3. Customers with fewer than 5 sessions and feedback below 5.
4. Customers who have not logged in during the past 60 days.
5. Churn Rate by Subscription Type.
6. Age Group-wise Churn Analysis.
7. Top 10 Customers with Longest Subscriptions.

## 7. SQL Concepts Used

- CREATE DATABASE
- CREATE TABLE
- SELECT
- WHERE
- GROUP BY
- ORDER BY
- COUNT()
- SUM()
- AVG()
- CASE WHEN
- DATEDIFF()
- LIMIT
- DATE_SUB()

---

# Part B – Power BI

## 8. Data Import

Imported `CustomerSubscriptions.csv` into Power BI Desktop using Get Data → Text/CSV.

## 9. Power Query

Used Power Query Editor for data preparation and transformation.

Tasks performed:

- Checked column names.
- Changed column data types.
- Checked missing values.
- Checked duplicate records.
- Checked data errors.
- Applied changes using Close & Apply.

## 10. DAX Measures

Created the following measures:

**Total Customers**
```dax
Total Customers =
COUNTROWS(CustomerSubscriptions)
```

**Churned Customers**
```dax
Churned Customers =
CALCULATE(
    COUNTROWS(CustomerSubscriptions),
    CustomerSubscriptions[IsChurned] = 1
)
```

**Churn Rate**
```dax
Churn Rate =
DIVIDE(
    [Churned Customers],
    [Total Customers],
    0
)
```

**Average Feedback Score**
```dax
Avg Feedback Score =
AVERAGE(CustomerSubscriptions[FeedbackScore])
```

**Average Days Since Last Login**
```dax
Avg Days Since Last Login =
AVERAGEX(
    CustomerSubscriptions,
    DATEDIFF(
        CustomerSubscriptions[LastLoginDate],
        TODAY(),
        DAY
    )
)
```

## 11. Calculated Columns

Created the following calculated columns:

- Customer Status
- Subscription Month
- Age Group

## 12. Dashboard Visualizations

Created the following Power BI visuals:

1. **Donut Chart:** Active vs Churned Customers.
2. **Bar Chart:** Churn Rate by Subscription Type.
3. **Line Chart:** Monthly Subscription Cohort Churn Trend.
4. **Scatter Chart:** Feedback Score vs Total Sessions.

## 13. KPI Cards

Created four KPI Cards:

- Total Customers
- Churn Rate
- Average Feedback Score
- Average Days Since Last Login

## 14. Dashboard Slicers

Created three interactive slicers:

- SubscriptionType
- Gender
- Age Group

These slicers help filter and analyze customer data.

## 15. Project Conclusion

SQL was used for database creation, data management, and customer churn analysis.

Power Query was used for data cleaning and transformation.

DAX was used to calculate business metrics.

Power BI was used to create an interactive dashboard to understand customer behavior and churn patterns.

**Note:** The dataset does not contain a ChurnDate column. Therefore, the monthly trend is based on SubscriptionDate (customer joining month), not the actual cancellation month.

## 16. Project Files

| File Name | Description |
|---|---|
| CustomerSubscriptions.csv | Dataset |
| ChurnAnalysis.sql | SQL Script |
| ChurnDashboard.pbix | Power BI Dashboard |
| README.md | Project Documentation |
