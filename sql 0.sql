CREATE DATABASE retail_project;
USE retail_project;

CREATE TABLE sales (
  Product_ID INT,
  Sale_Date VARCHAR(30),
  Sales_Rep VARCHAR(50),
  Region VARCHAR(20),
  Sales_Amount DECIMAL(14,2),
  Quantity_Sold INT,
  Product_Category VARCHAR(30),
  Unit_Cost DECIMAL(10,2),
  Unit_Price DECIMAL(10,2),
  Customer_Type VARCHAR(20),
  Discount DECIMAL(4,2),
  Payment_Method VARCHAR(30),
  Sales_Channel VARCHAR(20),
  Region_and_Sales_Rep VARCHAR(60)
);