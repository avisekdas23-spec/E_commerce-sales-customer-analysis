--- ALTER Customers Column ---

ALTER TABLE CUSTOMERS
DROP COLUMN Date_of_Birth;

--- UPDATE Customer Coloumn ---

UPDATE CUSTOMERS
SET Phone = LTRIM(Phone, '-');
--Verify--
SELECT Customer_ID, Customer_Name, Phone
FROM CUSTOMERS;