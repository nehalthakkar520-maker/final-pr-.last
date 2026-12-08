CREATE DATABASE ChurnAnalysisDB;
USE ChurnAnalysisDB;

CREATE TABLE CustomerSubscriptions (
    CustomerID INT,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(20),
    SubscriptionType VARCHAR(20),
    SubscriptionDate DATE,
    LastLoginDate DATE,
    TotalSessions INT,
    FeedbackScore INT,
    IsChurned INT
);

-- 1. Total active and churned customers by SubscriptionType
SELECT
    SubscriptionType,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN IsChurned = 0 THEN 1 ELSE 0 END) AS ActiveCustomers,
    SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers
FROM CustomerSubscriptions
GROUP BY SubscriptionType;

-- 2. Average FeedbackScore by SubscriptionType and Gender
SELECT
    SubscriptionType,
    Gender,
    AVG(FeedbackScore) AS AverageFeedbackScore
FROM CustomerSubscriptions
GROUP BY SubscriptionType, Gender;

-- 3. Customers with fewer than 5 sessions and feedback below 5
SELECT *
FROM CustomerSubscriptions
WHERE TotalSessions < 5
AND FeedbackScore < 5;

-- 4. Customers who have not logged in for the past 60 days
SELECT *
FROM CustomerSubscriptions
WHERE LastLoginDate < DATE_SUB(CURDATE(), INTERVAL 60 DAY);

-- 5. Churn rate by SubscriptionType
SELECT
    SubscriptionType,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned = 1) AS ChurnedCustomers,
    (SUM(IsChurned = 1) / COUNT(*)) * 100 AS ChurnRate
FROM CustomerSubscriptions
GROUP BY SubscriptionType;

-- 6. Age group-wise churn analysis
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS AgeGroup,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned = 1) AS ChurnedCustomers,
    (SUM(IsChurned = 1) / COUNT(*)) * 100 AS ChurnRate
FROM CustomerSubscriptions
GROUP BY AgeGroup;

-- 7. Top 10 customers with longest subscriptions
SELECT
    CustomerID,
    Name,
    SubscriptionDate,
    DATEDIFF(CURDATE(), SubscriptionDate) AS SubscriptionDays
FROM CustomerSubscriptions
ORDER BY SubscriptionDate ASC
LIMIT 10;
