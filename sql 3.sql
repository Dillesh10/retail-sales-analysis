USE retail_project;

CREATE VIEW sales_clean AS
SELECT
  CAST(Sale_Date AS DATE) AS Sale_Date,
  Region,
  Product_Category,
  Sales_Channel,
  Quantity_Sold,
  Sales_Amount AS Revenue,
  Quantity_Sold * Unit_Cost AS Cost,
  Sales_Amount - (Quantity_Sold * Unit_Cost) AS Profit
FROM sales;

SELECT * FROM sales_clean LIMIT 5;

SELECT
  ROUND(SUM(Revenue), 2) AS total_revenue,
  ROUND(SUM(Profit), 2) AS total_profit,
  SUM(Quantity_Sold) AS units_sold,
  ROUND(SUM(Profit) / SUM(Revenue) * 100, 2) AS profit_margin_pct,
  SUM(Profit < 0) AS loss_making_sales
FROM sales_clean;