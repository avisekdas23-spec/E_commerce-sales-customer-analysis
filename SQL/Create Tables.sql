DROP TABLE IF EXISTS
    public.sales,
    public.products,
    public.customers
CASCADE;


--- Table Creation ---

CREATE TABLE customers 
(   
    Customer_ID VARCHAR(20) PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Gender VARCHAR(15),
    Age INTEGER,
    Age_Group VARCHAR(20),
    Date_of_Birth DATE,
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    State VARCHAR(50),
    Pincode VARCHAR(10),
    Registration_Date DATE,
    Customer_Tier VARCHAR(20),
    Total_Orders INTEGER DEFAULT 0,
    Total_Spent NUMERIC(12,2) DEFAULT 0.00
);

SELECT * FROM customers

CREATE TABLE products
(
	   Product_ID VARCHAR(20) PRIMARY KEY,
    Product_Name VARCHAR(150),
    Category VARCHAR(50),
    Brand VARCHAR(50),
    Original_Price NUMERIC(12,2),
    Discount_Percent NUMERIC(5,2),
    Discount_Amount NUMERIC(12,2),
    Selling_Price NUMERIC(12,2),
    Stock_Quantity INTEGER,
    Weight_kg NUMERIC(8,3),
    Avg_Rating NUMERIC(3,2),
    Total_Reviews INTEGER

);

SELECT * FROM products

CREATE TABLE sales
(
    Order_ID VARCHAR(20) PRIMARY KEY,
    Customer_ID VARCHAR(20),
    Product_ID VARCHAR(20),

    Order_Date DATE,
    Order_Time TIME,
    Delivery_Date DATE,

    Quantity INTEGER,
    Unit_Price NUMERIC(12,2),
    Order_Value NUMERIC(12,2),
    Shipping_Cost NUMERIC(10,2),

    Coupon_Code VARCHAR(30),
    Coupon_Discount NUMERIC(10,2),
    Total_Amount NUMERIC(12,2),

    Payment_Mode VARCHAR(30),
    Order_Status VARCHAR(30),

    Rating NUMERIC(3,2),
    Review_Text TEXT,

    City VARCHAR(50),
    State VARCHAR(50),

    Customer_Age INTEGER,
    Customer_Age_Group VARCHAR(20),

    CONSTRAINT fk_sales_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES CUSTOMERS(Customer_ID),

    CONSTRAINT fk_sales_product
        FOREIGN KEY (Product_ID)
        REFERENCES PRODUCTS(Product_ID)
);

SELECT * FROM products