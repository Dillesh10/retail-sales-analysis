USE retail_project;

SELECT Region, Product_Category,
  ROUND(SUM(Revenue),0) AS revenue,
  ROUND(SUM(Profit),0) AS profit,
  ROUND(SUM(Profit)/SUM(Revenue)*100,2) AS margin_pct
FROM sales_clean
GROUP BY Region, Product_Category
ORDER BY profit DESC;

SELECT Sales_Channel,
  ROUND(SUM(Revenue),0) AS revenue,
  ROUND(SUM(Profit),0) AS profit,
  ROUND(SUM(Profit)/SUM(Revenue)*100,2) AS margin_pct
FROM sales_clean
GROUP BY Sales_Channel;

SELECT DATE_FORMAT(Sale_Date,'%Y-%m') AS sales_month,
  ROUND(SUM(Revenue),0) AS revenue,
  ROUND(SUM(Profit),0) AS profit
FROM sales_clean
GROUP BY sales_month
ORDER BY sales_month;