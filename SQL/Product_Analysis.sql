------------------------------------------------------------------------------------
-- PRODUCT PERFORMNACE ANALYSIS --
------------------------------------------------------------------------------------


--- TOP 10 PRODUCTS REVENIEW WISE ---

SELECT
p.Product_ID,
p.Product_Name,
p.Category,
p.Brand,
SUM(s.Quantity)AS Total_Quantity_Sold,
SUM(s.Total_Amount)AS Total_Revenue
FROM Products p
INNER JOIN Sales s
	ON p.Product_ID = s.Product_ID
WHERE s.Order_Status = 'Delivered'

GROUP BY
p.Product_ID,
p.Product_Name,
p.Category,
p.Brand
ORDER BY Total_Revenue DESC
LIMIT 10;

--- PRODUCT WITH HIGHEST AVERAGE RATING ---

SELECT
    Product_ID,
    Product_Name,
    Category,
    Brand,
    Avg_Rating,
    Total_Reviews
FROM PRODUCTS

ORDER BY Avg_Rating DESC
LIMIT 10;

--- Which category has the highest number of products ---
SELECT
    Category,
    COUNT(Product_ID) AS Total_Products
FROM PRODUCTS
GROUP BY Category
ORDER BY Total_Products DESC
LIMIT 1
;


--- Which brand has the highest average rating --- 

SELECT
    Brand,
	
    ROUND(AVG(Avg_Rating), 2) AS Average_Rating
FROM products
GROUP BY Brand
ORDER BY Average_Rating DESC
LIMIT 1;


--- Which products have received the most reviews --- 
SELECT
	Product_ID,
	Product_Name,
	

	SUM(Total_Reviews) AS Most_Reviewed
FROM products
GROUP BY Product_Name,
		 Product_ID
ORDER BY Most_Reviewed DESC
LIMIT 1;

----------------------------------------------------------
--- Discount Effectiveness Analysis
----------------------------------------------------------

---1. Which products receive the highest discounts?

SELECT
    Product_ID,
    Product_Name,
    Category,
    Brand,
    Discount_Percent,
    Discount_Amount
FROM PRODUCTS
ORDER BY Discount_Percent DESC
LIMIT 1;


---2. Which discount percentage generates the highest sales volume?

SELECT
    p.Discount_Percent,
    COUNT(s.Order_ID) AS Total_Orders,
    SUM(s.Quantity) AS Total_Quantity_Sold
FROM PRODUCTS p
INNER JOIN SALES s
    ON p.Product_ID = s.Product_ID
WHERE s.Order_Status = 'Delivered'
GROUP BY p.Discount_Percent
ORDER BY Total_Quantity_Sold DESC
LIMIT 1;

---4. Do heavily discounted products generate more revenue?

SELECT
    p.Discount_Percent,
    COUNT(s.Order_ID) AS Total_Orders,
    SUM(s.Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(s.Total_Amount), 2) AS Total_Revenue,
    ROUND(AVG(s.Total_Amount), 2) AS Average_Order_Value
FROM PRODUCTS p
INNER JOIN SALES s
    ON p.Product_ID = s.Product_ID
WHERE s.Order_Status = 'Delivered'
GROUP BY p.Discount_Percent
ORDER BY Total_Revenue DESC;



---5. Which products have high discounts but low sales?
SELECT
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Brand,
    p.Discount_Percent,
    SUM(s.Quantity) AS Total_Quantity_Sold,
    COUNT(s.Order_ID) AS Total_Orders,
    ROUND(SUM(s.Total_Amount), 2) AS Total_Revenue

FROM PRODUCTS p

LEFT JOIN SALES s
    ON p.Product_ID = s.Product_ID
    AND s.Order_Status = 'Delivered'

WHERE p.Discount_Percent >= 20

GROUP BY
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Brand,
    p.Discount_Percent

HAVING COALESCE(SUM(s.Quantity), 0) <= 10

ORDER BY Total_Quantity_Sold ;


SELECT COUNT(*) AS Total_Products
FROM PRODUCTS;

