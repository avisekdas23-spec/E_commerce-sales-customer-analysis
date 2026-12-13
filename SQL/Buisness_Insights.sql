--------------------------
--- Order Status Analysis 
--------------------------

--How many orders are Delivered, Pending, Cancelled or Returned?

SELECT 
	CASE
		WHEN (Order_Status = 'Delivered') THEN 'Delivered'
		WHEN (Order_Status = 'Shipped') THEN 'Shipped'
		WHEN (Order_Status = 'Processing') THEN 'Processing'
		WHEN (Order_Status = 'Returned') THEN 'Returned'
		WHEN (Order_Status = 'Cancelled') THEN 'Cancelled'
		ELSE 'Other'
	END AS Order_Status,
	COUNT(Order_ID) AS Total_Orders
FROM sales
GROUP BY Order_Status
ORDER BY Total_Orders DESC;
	
--What percentage of orders are successfully delivered?
SELECT
    COUNT(*) AS total_orders,

    COUNT(CASE
        WHEN Order_Status = 'Delivered'
        THEN 1
    END) AS Delivered_Orders,

    ROUND(
        COUNT(CASE
            WHEN Order_Status = 'Delivered'
            THEN 1
        END) * 100.0 / COUNT(*),
        2
    ) AS Delivered_Percentage

FROM sales;
--Which order status contributes to the highest revenue?

SELECT
	Order_Status,
	SUM(Total_Amount)AS Total_Revenue
FROM sales
GROUP BY Order_Status
Order BY Total_Revenue DESC
LIMIT 1;

--What is the cancellation rate?
SELECT
    COUNT(*) AS Total_Orders,

    COUNT(CASE
        WHEN Order_Status = 'Cancelled'
        THEN 1
    END) AS Cancelled_Orders,

    ROUND(
        COUNT(CASE
            WHEN Order_Status = 'Cancelled'
            THEN 1
        END) * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate

FROM sales;
--Which month has the highest number of cancelled orders?
SELECT
    TO_CHAR(order_date, 'Month') AS month_name,
    EXTRACT(MONTH FROM order_date) AS month_number,
    COUNT(order_id) AS total_cancelled_orders

FROM Sales

WHERE Order_Status = 'Cancelled'

GROUP BY
    EXTRACT(MONTH FROM Order_Date),
    TO_CHAR(Order_Date, 'Month')

ORDER BY total_cancelled_orders DESC

LIMIT 1;


----------------------------------------------------
--Inventory Management Analysis
-----------------------------------------------------

---The inventory team wants to identify products that require restocking.

--Which products have high stock but low sales?

SELECT
    p.Product_ID,
    p.Product_Name,
    p.Stock_Quantity,
    COALESCE(SUM(s.Quantity), 0) AS Total_Quantity_Sold
FROM PRODUCTS p
LEFT JOIN SALES s
    ON p.Product_ID = s.Product_ID
    AND s.Order_Status = 'Delivered'
GROUP BY
    p.Product_ID,
    p.Product_Name,
    p.Stock_Quantity
ORDER BY Total_Quantity_Sold DESC;
 
 ---Which products have low stock but high demand?
 
SELECT
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Brand,
    p.Stock_Quantity,
    COALESCE(SUM(s.Quantity), 0) AS Total_Quantity_Sold,
    COUNT(s.Order_ID) AS Total_Orders
FROM PRODUCTS p
LEFT JOIN SALES s
    ON p.Product_ID = s.Product_ID
    AND s.Order_Status = 'Delivered'
GROUP BY
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Brand,
    p.Stock_Quantity
HAVING
    p.Stock_Quantity <= 20
    AND COALESCE(SUM(s.Quantity), 0) >= 50
ORDER BY
    Total_Quantity_Sold DESC;

 
---Identify products that need immediate restocking.

SELECT
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Brand,
    p.Stock_Quantity,
    COALESCE(SUM(s.Quantity), 0) AS Total_Quantity_Sold,
    COUNT(s.Order_ID) AS Total_Orders,

    CASE
        WHEN p.Stock_Quantity <= 5
             AND COALESCE(SUM(s.Quantity), 0) >= 50
            THEN 'URGENT RESTOCKING'

        WHEN p.Stock_Quantity <= 10
             AND COALESCE(SUM(s.Quantity), 0) >= 30
            THEN 'HIGH PRIORITY'

        WHEN p.Stock_Quantity <= 20
             AND COALESCE(SUM(s.Quantity), 0) >= 20
            THEN 'RESTOCK SOON'

        ELSE 'NORMAL'
    END AS Restocking_Status

FROM PRODUCTS p

LEFT JOIN SALES s
    ON p.Product_ID = s.Product_ID
    AND s.Order_Status = 'Delivered'

GROUP BY
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Brand,
    p.Stock_Quantity

HAVING
    p.Stock_Quantity <= 20
    AND COALESCE(SUM(s.Quantity), 0) >= 20

ORDER BY
    p.Stock_Quantity ASC,
    Total_Quantity_Sold DESC;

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



------------------------------------------------------------
--- Delivery Performance Analysis
------------------------------------------------------------


-- Calculate the average delivery time.

SELECT
	ROUND(
		AVG(Delivery_Date - Order_Date),
		2
		
	) AS Average_Delivery_Days
FROM SALES
WHERE
	Order_Status = 'Delivered'
	AND Delivery_Date IS NOT NULL
	AND Order_Date IS NOT NULL;

--- Which state has the longest average delivery time?

SELECT
    State,
    ROUND(
        AVG(Delivery_Date - Order_Date),
        2
    ) AS Average_Delivery_Days,
    COUNT(Order_ID) AS Total_Delivered_Orders
FROM SALES
WHERE
    Order_Status = 'Delivered'
    AND Delivery_Date IS NOT NULL
    AND Order_Date IS NOT NULL
GROUP BY State
ORDER BY Average_Delivery_Days DESC
LIMIT 1;


--- Which month has the highest delivery delays?

SELECT
    TO_CHAR(Order_Date, 'YYYY-MM') AS Order_Month,

    ROUND(
        AVG(Delivery_Date - Order_Date),
        2
    ) AS Average_Delivery_Days,

    COUNT(Order_ID) AS Total_Delivered_Orders

FROM SALES

WHERE
    Order_Status = 'Delivered'
    AND Delivery_Date IS NOT NULL
    AND Order_Date IS NOT NULL

GROUP BY
    TO_CHAR(Order_Date, 'YYYY-MM')

ORDER BY
    Average_Delivery_Days DESC

LIMIT 1;


--- What percentage of orders were delivered within 3 days?


SELECT
    COUNT(Order_ID) AS Total_Delivered_Orders,

    COUNT(*) FILTER (
        WHERE Delivery_Date - Order_Date <= 3
    ) AS Orders_Within_3_Days,

    ROUND(
        COUNT(*) FILTER (
            WHERE Delivery_Date - Order_Date <= 3
        ) * 100.0
        / NULLIF(COUNT(Order_ID), 0),
        2
    ) AS Delivery_Within_3_Days_Percentage

FROM SALES

WHERE
    Order_Status = 'Delivered'
    AND Delivery_Date IS NOT NULL
    AND Order_Date IS NOT NULL;