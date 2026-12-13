---------------------------------
---CUSTOMER ANALYSIS
---------------------------------


---Which state has the highest customer concentration?---

SELECT
	State,
	COUNT(Customer_ID) AS Total_Customers
FROM Customers
GROUP BY State
ORDER BY Total_Customers DESC
LIMIT 1;
	
---Who are the top 10 customers based on Total_Spent?---

SELECT
    Customer_ID,
    Customer_Name,
    Customer_Tier,
    Total_Spent
FROM CUSTOMERS
GROUP BY Customer_ID
ORDER BY Total_Spent DESC
LIMIT 10;

-----------------------------------------
---CUSTOMER SEGMENTATION
-----------------------------------------
--Identify customers who have not purchased in the last 90 days.

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.Customer_Tier,
    MAX(s.Order_Date) AS Last_Purchase_Date,
    CURRENT_DATE - MAX(s.Order_Date) AS Days_Since_Last_Purchase
FROM CUSTOMERS c
LEFT JOIN SALES s
    ON c.Customer_ID = s.Customer_ID
    AND s.Order_Status = 'Delivered'
GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.Customer_Tier
HAVING
    MAX(s.Order_Date) < CURRENT_DATE - INTERVAL '90 days'
    OR MAX(s.Order_Date) IS NULL
ORDER BY Last_Purchase_Date ASC NULLS FIRST;

-- Which customer tier has the highest inactivity?

WITH Customer_Activity AS
(
    SELECT
        c.Customer_ID,
        c.Customer_Tier,
        MAX(s.Order_Date) AS Last_Purchase_Date
    FROM CUSTOMERS c
    LEFT JOIN SALES s
        ON c.Customer_ID = s.Customer_ID
        AND s.Order_Status = 'Delivered'
    GROUP BY
        c.Customer_ID,
        c.Customer_Tier
)
SELECT
    Customer_Tier,
    COUNT(*) AS Total_Customers,

    COUNT(*) FILTER (
        WHERE Last_Purchase_Date < CURRENT_DATE - INTERVAL '90 days'
           OR Last_Purchase_Date IS NULL
    ) AS Inactive_Customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE Last_Purchase_Date < CURRENT_DATE - INTERVAL '90 days'
               OR Last_Purchase_Date IS NULL
        ) * 100.0 / COUNT(*),
        2
    ) AS Inactivity_Percentage

FROM Customer_Activity
GROUP BY Customer_Tier
ORDER BY Inactivity_Percentage DESC;

-- Which age group has the highest churn?

WITH Customer_Activity AS
(
    SELECT
        c.Customer_ID,
        c.Age_Group,
        MAX(s.Order_Date) AS Last_Purchase_Date
    FROM CUSTOMERS c
    LEFT JOIN SALES s
        ON c.Customer_ID = s.Customer_ID
        AND s.Order_Status = 'Delivered'
    GROUP BY
        c.Customer_ID,
        c.Age_Group
)

SELECT
    Age_Group,
    COUNT(*) AS Total_Customers,

    COUNT(*) FILTER (
        WHERE Last_Purchase_Date < CURRENT_DATE - INTERVAL '120 days'
           OR Last_Purchase_Date IS NULL
    ) AS Inactive_Customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE Last_Purchase_Date < CURRENT_DATE - INTERVAL '120 days'
               OR Last_Purchase_Date IS NULL
        ) * 100.0 / COUNT(*),
        2
    ) AS Churn_Percentage

FROM Customer_Activity
GROUP BY Age_Group
ORDER BY Churn_Percentage DESC;

---------------------------------------------------------
---Customer Retention Analysis
---------------------------------------------------------

--The marketing team wants to identify loyal customers and customers who may have stopped purchasing.

SELECT
    Customer_ID,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Total_Amount) AS Total_Revenue
FROM SALES
WHERE Order_Status = 'Delivered'
GROUP BY Customer_ID
HAVING
    COUNT(Order_ID) >= 5
    AND SUM(Total_Amount) > 10000
ORDER BY Total_Revenue DESC;


 --Which customer tier has the highest repeat purchase rate?
 
WITH Customer_Orders AS
(
    SELECT
        c.Customer_ID,
        c.Customer_Tier,
        COUNT(s.Order_ID) AS Total_Orders
    FROM CUSTOMERS c
    LEFT JOIN SALES s
        ON c.Customer_ID = s.Customer_ID
        AND s.Order_Status = 'Delivered'
    GROUP BY
        c.Customer_ID,
        c.Customer_Tier
),

Tier_Repeat_Rate AS
(
    SELECT
        Customer_Tier,
        COUNT(*) AS Total_Customers,

        COUNT(*) FILTER (
            WHERE Total_Orders > 1
        ) AS Repeat_Customers,

        ROUND(
            COUNT(*) FILTER (WHERE Total_Orders > 1) * 100.0
            / NULLIF(COUNT(*), 0),
            2
        ) AS Repeat_Purchase_Rate

    FROM Customer_Orders
    GROUP BY Customer_Tier
)

SELECT *
FROM Tier_Repeat_Rate
ORDER BY Repeat_Purchase_Rate DESC;
 
 --Identify customers who have not purchased recently.
 WITH Last_Purchase AS
(
    SELECT
        c.Customer_ID,
        c.Customer_Name,
        c.Customer_Tier,
        MAX(s.Order_Date) AS Last_Order_Date
    FROM CUSTOMERS c
    LEFT JOIN SALES s
        ON c.Customer_ID = s.Customer_ID
        AND s.Order_Status = 'Delivered'
    GROUP BY
        c.Customer_ID,
        c.Customer_Name,
        c.Customer_Tier
)

SELECT
    Customer_ID,
    Customer_Name,
    Customer_Tier,
    Last_Order_Date,
    CURRENT_DATE - Last_Order_Date AS Days_Since_Last_Purchase,

    CASE
        WHEN Last_Order_Date IS NULL THEN 'NEVER PURCHASED'
        WHEN Last_Order_Date < CURRENT_DATE - INTERVAL '180 days'
            THEN 'HIGHLY INACTIVE'
        WHEN Last_Order_Date < CURRENT_DATE - INTERVAL '90 days'
            THEN 'INACTIVE'
        ELSE 'ACTIVE'
    END AS Customer_Status

FROM Last_Purchase

WHERE
    Last_Order_Date IS NULL
    OR Last_Order_Date < CURRENT_DATE - INTERVAL '90 days'

ORDER BY Last_Order_Date ASC NULLS FIRST;
-- Which customers have high spending but low order frequency?

WITH Customer_Analysis AS
(
    SELECT
        c.Customer_ID,
        c.Customer_Name,
        c.Customer_Tier,
        COUNT(s.Order_ID) AS Total_Orders,
        COALESCE(SUM(s.Total_Amount), 0) AS Total_Spending,
        COALESCE(AVG(s.Total_Amount), 0) AS Average_Order_Value
    FROM CUSTOMERS c
    LEFT JOIN SALES s
        ON c.Customer_ID = s.Customer_ID
        AND s.Order_Status = 'Delivered'
    GROUP BY
        c.Customer_ID,
        c.Customer_Name,
        c.Customer_Tier
)

SELECT
    Customer_ID,
    Customer_Name,
    Customer_Tier,
    Total_Orders,
    ROUND(Total_Spending, 2) AS Total_Spending,
    ROUND(Average_Order_Value, 2) AS Average_Order_Value,

    CASE
        WHEN Total_Spending >= 50000 AND Total_Orders <= 3
            THEN 'HIGH SPENDING - LOW FREQUENCY'
        WHEN Total_Spending >= 30000 AND Total_Orders <= 5
            THEN 'POTENTIAL HIGH VALUE'
        ELSE 'NORMAL'
    END AS Customer_Category

FROM Customer_Analysis

WHERE Total_Spending >= 30000
  AND Total_Orders <= 5

ORDER BY Total_Spending DESC;

