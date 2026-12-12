USE retail_project;

SELECT * FROM sales LIMIT 5;

SELECT Region, Product_Category, Sales_Channel, COUNT(*) AS total_rows
FROM sales
GROUP BY Region, Product_Category, Sales_Channel
ORDER BY Region, Product_Category, Sales_Channel;

SELECT
  SUM(Sale_Date = '') AS missing_dates,
  SUM(Sales_Amount <= 0) AS bad_sales,
  SUM(Quantity_Sold <= 0) AS bad_quantity,
  SUM(Unit_Price < Unit_Cost) AS price_below_cost
FROM sales;