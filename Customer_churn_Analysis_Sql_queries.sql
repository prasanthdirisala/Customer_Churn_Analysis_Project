/* =====================================
   CUSTOMER CHURN ANALYSIS PROJECT
   ===================================== */

-- 1. Customer Churn Analysis Table

CREATE TABLE customer_churn (
    customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(25),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(25),
    OnlineBackup VARCHAR(25),
    DeviceProtection VARCHAR(25),
    TechSupport VARCHAR(25),
    StreamingTV VARCHAR(25),
    StreamingMovies VARCHAR(25),
    Contract VARCHAR(25),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(5)
);

-- 2. Total Customers

SELECT COUNT(*) AS Total_Customers
FROM customer_churn;

-- 3. Churned Customers

SELECT COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn = 'Yes';

-- 4. Churn Rate

SELECT ROUND(
100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
2
) AS Churn_Rate
FROM customer_churn;

-- 5. Customer Distribution by Gender

SELECT gender,
COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY gender;

-- 6. Churned Customers by Gender

SELECT gender,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY gender;

-- 7. Customer Distribution by Contract Type

SELECT Contract,
COUNT(*) AS Customers
FROM customer_churn
GROUP BY Contract;

-- 8. Churn Analysis by Contract Type

SELECT Contract,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY Contract
ORDER BY Churned_Customers DESC;

-- 9. Customer Distribution by Internet Service

SELECT InternetService,
COUNT(*) AS Customers
FROM customer_churn
GROUP BY InternetService;

-- 10. Churn Analysis by Internet Service

SELECT InternetService,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY InternetService;

-- 11. Churn Analysis by Payment Method

SELECT PaymentMethod,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY PaymentMethod
ORDER BY Churned_Customers DESC;

-- 12. Average Monthly Charges

SELECT ROUND(AVG(MonthlyCharges),2)
AS Avg_Monthly_Charges
FROM customer_churn;

-- 13. Average Monthly Charges by Churn Status

SELECT Churn,
ROUND(AVG(MonthlyCharges),2)
AS Avg_Monthly_Charges
FROM customer_churn
GROUP BY Churn;

-- 14. Average Customer Tenure
   
SELECT ROUND(AVG(tenure),2)
AS Avg_Tenure
FROM customer_churn;

-- 15. Average Tenure by Churn Status
  
SELECT Churn,
ROUND(AVG(tenure),2)
AS Avg_Tenure
FROM customer_churn
GROUP BY Churn;

-- 16. Churn Analysis for Senior Citizens
   
SELECT SeniorCitizen,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY SeniorCitizen;

-- 17. Churn Analysis by Partner Status
   
SELECT Partner,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY Partner;

-- 18. Churn Analysis by Dependents
   
SELECT Dependents,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY Dependents;

/* 
   19. Identify High-Risk Customers
   Criteria:
   - Month-to-Month Contract
   - Tenure less than 12 months
   - Monthly Charges greater than 80
   */

SELECT *
FROM customer_churn
WHERE Contract='Month-to-month'
AND tenure < 12
AND MonthlyCharges > 80;

-- 20. Count of High-Risk Customers

SELECT COUNT(*) AS High_Risk_Customers
FROM customer_churn
WHERE Contract='Month-to-month'
AND tenure < 12
AND MonthlyCharges > 80;

-- 21. Top 10 High Value Customers Based on Total Charges
   
SELECT customerID,
TotalCharges
FROM customer_churn
ORDER BY TotalCharges DESC
LIMIT 10;

-- 22. Churn Rate by Contract Type
   
SELECT Contract,
ROUND(
100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
/ COUNT(*),
2
) AS Churn_Rate
FROM customer_churn
GROUP BY Contract;

-- 23. Churn Rate by Internet Service
  
SELECT InternetService,
ROUND(
100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
/ COUNT(*),
2
) AS Churn_Rate
FROM customer_churn
GROUP BY InternetService;

-- 24. Churn Rate by Payment Method
   
SELECT PaymentMethod,
ROUND(
100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
/ COUNT(*),
2
) AS Churn_Rate
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

-- 25. Top Churn Driver Combinations

SELECT Contract,
InternetService,
PaymentMethod,
COUNT(*) AS Churn_Count
FROM customer_churn
WHERE Churn='Yes'
GROUP BY Contract,
InternetService,
PaymentMethod
ORDER BY Churn_Count DESC
LIMIT 5;

-- 26. Which State of Customers Has the Highest Churn?

SELECT MultipleLines,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY MultipleLines
ORDER BY Churned_Customers DESC;

-- 27. Which Customers Have Stayed the Longest?
  
SELECT customerID,
tenure
FROM customer_churn
ORDER BY tenure DESC
LIMIT 10;

-- 28. Customers Paying More Than Average Monthly Charges

SELECT customerID,
MonthlyCharges
FROM customer_churn
WHERE MonthlyCharges >
(
SELECT AVG(MonthlyCharges)
FROM customer_churn
);

-- 29. Churned Customers With Highest Monthly Charges

SELECT customerID,
MonthlyCharges
FROM customer_churn
WHERE Churn='Yes'
ORDER BY MonthlyCharges DESC
LIMIT 10;

-- 30. Services Used by Churned Customers

SELECT
OnlineSecurity,
COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY OnlineSecurity;

-- 31. Customers Having Both Tech Support and Online Backup

SELECT COUNT(*) AS Total_Customers
FROM customer_churn
WHERE TechSupport='Yes'
AND OnlineBackup='Yes';