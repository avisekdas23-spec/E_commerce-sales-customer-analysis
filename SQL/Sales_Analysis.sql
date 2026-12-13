----------------------------------------------------------------
--- Sales Performance Analysis---
----------------------------------------------------------------

---What is the total revenue generated?
SELECT 
	SUM(Total_Amount) As Total_Revenue
FROM sales
WHERE Order_Status = 'Delivered';

---How many orders have been placed?
SELECT
	COUNT(Order_ID) AS Total_Order
FROM sales;
---What is the total quantity of products sold?
SELECT
    SUM(Quantity) AS Total_Quantity_Sold
FROM SALES
WHERE Order_Status = 'Delivered';

---What is the average order value (AOV)?

SELECT
    ROUND(AVG(Total_Amount), 2) AS Average_Order_Value
FROM SALES
WHERE Order_Status = 'Delivered';

---Which month generated the highest revenue?
SELECT
    DATE_TRUNC('month', Order_Date)::DATE AS Sales_Month,
    ROUND(SUM(Total_Amount), 2) AS Monthly_Revenue
FROM SALES
WHERE Order_Status = 'Delivered'
GROUP BY DATE_TRUNC('month', Order_Date)
ORDER BY Monthly_Revenue DESC
LIMIT 1;

--- Monthly Revenue Growth Analysis

WITH Monthly_Revenue AS
(
    SELECT
        DATE_TRUNC('month', Order_Date)::DATE AS Sales_Month,
        SUM(Total_Amount) AS Revenue,
        COUNT(Order_ID) AS Total_Orders
    FROM SALES
    WHERE Order_Status = 'Delivered'
    GROUP BY DATE_TRUNC('month', Order_Date)
),

Revenue_Growth AS
(
    SELECT
        Sales_Month,
        Revenue,
        Total_Orders,

        LAG(Revenue) OVER (
            ORDER BY Sales_Month
        ) AS Previous_Month_Revenue

    FROM Monthly_Revenue
)

SELECT
    Sales_Month,
    ROUND(Revenue, 2) AS Monthly_Revenue,
    Total_Orders,
    ROUND(Previous_Month_Revenue, 2) AS Previous_Month_Revenue,

    ROUND(
        (Revenue - Previous_Month_Revenue) * 100.0
        / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS MoM_Growth_Percentage,

    CASE
        WHEN Previous_Month_Revenue IS NULL THEN 'First Month'
        WHEN Revenue > Previous_Month_Revenue THEN 'Growth'
        WHEN Revenue < Previous_Month_Revenue THEN 'Decline'
        ELSE 'No Change'
    END AS Revenue_Status

FROM Revenue_Growth
ORDER BY Sales_Month;

--------------------------------------
 --Calculate monthly revenue.
--------------------------------------
 SELECT
    DATE_TRUNC('month', Order_Date)::DATE AS Sales_Month,
    ROUND(SUM(Total_Amount), 2) AS Monthly_Revenue
FROM SALES
WHERE Order_Status = 'Delivered'
GROUP BY DATE_TRUNC('month', Order_Date)
ORDER BY Sales_Month;

 -- Calculate month-over-month revenue growth.
 
 WITH Monthly_Revenue AS
(
    SELECT
        DATE_TRUNC('month', Order_Date)::DATE AS Sales_Month,
        SUM(Total_Amount) AS Revenue
    FROM SALES
    WHERE Order_Status = 'Delivered'
    GROUP BY DATE_TRUNC('month', Order_Date)
),

Previous_Month AS
(
    SELECT
        Sales_Month,
        Revenue,
        LAG(Revenue) OVER (ORDER BY Sales_Month) AS Previous_Month_Revenue
    FROM Monthly_Revenue
)

SELECT
    Sales_Month,
    ROUND(Revenue, 2) AS Current_Month_Revenue,
    ROUND(Previous_Month_Revenue, 2) AS Previous_Month_Revenue,

    ROUND(
        (Revenue - Previous_Month_Revenue)
        * 100.0 / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS MoM_Growth_Percentage

FROM Previous_Month
ORDER BY Sales_Month;

--Identify the month with the highest growth.

 WITH Monthly_Revenue AS
(
    SELECT
        DATE_TRUNC('month', Order_Date)::DATE AS Sales_Month,
        SUM(Total_Amount) AS Revenue
    FROM SALES
    WHERE Order_Status = 'Delivered'
    GROUP BY DATE_TRUNC('month', Order_Date)
),

MoM_Growth AS
(
    SELECT
        Sales_Month,
        Revenue,
        LAG(Revenue) OVER (ORDER BY Sales_Month) AS Previous_Month_Revenue
    FROM Monthly_Revenue
)

SELECT
    Sales_Month,
    ROUND(Revenue, 2) AS Current_Revenue,
    ROUND(Previous_Month_Revenue, 2) AS Previous_Revenue,
    ROUND(
        (Revenue - Previous_Month_Revenue) * 100.0
        / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS Growth_Percentage
FROM MoM_Growth
WHERE Previous_Month_Revenue > 0
ORDER BY Growth_Percentage DESC
LIMIT 1;
 
 --Identify months where revenue declined.
 
WITH Monthly_Revenue AS
(
    SELECT
        DATE_TRUNC('month', Order_Date)::DATE AS Sales_Month,
        SUM(Total_Amount) AS Revenue
    FROM SALES
    WHERE Order_Status = 'Delivered'
    GROUP BY DATE_TRUNC('month', Order_Date)
),

MoM_Growth AS
(
    SELECT
        Sales_Month,
        Revenue,
        LAG(Revenue) OVER (ORDER BY Sales_Month) AS Previous_Month_Revenue
    FROM Monthly_Revenue
)

SELECT
    Sales_Month,
    ROUND(Revenue, 2) AS Current_Month_Revenue,
    ROUND(Previous_Month_Revenue, 2) AS Previous_Month_Revenue,
    ROUND(
        (Revenue - Previous_Month_Revenue) * 100.0
        / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS Revenue_Decline_Percentage
FROM MoM_Growth
WHERE Revenue < Previous_Month_Revenue
ORDER BY Sales_Month;


