-- Preliminary
Create schema Churn_80;
Use Churn_80;

-- Data Exploration
SELECT 
    *
FROM
    churn_big20;
SELECT 
    *
FROM
    churn_big80;

-- Churn Datasets (churn_80 & churn_20)
-- Customer Behavior & Retention Analytics

SELECT DISTINCT
    State
FROM
    churn_big80
ORDER BY State ASC;
SELECT DISTINCT
    State
FROM
    churn_big20
ORDER BY State ASC;

-- 2. Find the total number of customers who do NOT have an 'International plan'.
SELECT 
    COUNT(*)
FROM
    churn_big80
WHERE
    `International plan` = 'NO';
SELECT 
    COUNT(*)
FROM
    churn_big20
WHERE
    `International plan` = 'No';

-- 3. Find the average Total day charge for customers who have 'Churned' vs. those who haven't.

SELECT 
    Churn, AVG(`Total day charge`)
FROM
    (SELECT 
        *
    FROM
        churn_big80 UNION ALL SELECT 
        *
    FROM
        churn_big20) AS combined
GROUP BY Churn;

-- 4. Identify "Power Users": Customers with more than 300 Total day minutes AND more than 300 Total night minutes.
SELECT 
    *
FROM
    churn_big80
WHERE
    `Total day minutes` > 300
        AND `Total night minutes` > 300;

SELECT 
    *
FROM
    (SELECT 
        *
    FROM
        churn_big80 UNION ALL SELECT 
        *
    FROM
        churn_big20) AS Power_Users
WHERE
    `Total day minutes` > 300
        AND `Total night minutes` > 300;

-- 5. Calculate the Churn Rate per State. Display only states where the churn rate is higher than 20%.
SELECT 
    *
FROM
    churn_big80;

SELECT 
    State,
    (SUM(CASE
        WHEN Churn = 'True' THEN 1
        ELSE 0
    END) / COUNT(*)) * 100 AS churn_rate
FROM
    churn_big80
GROUP BY State
HAVING churn_rate > 20;

