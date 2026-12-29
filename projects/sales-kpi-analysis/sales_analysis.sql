-- 1. Overall KPIs (9,800 rows, 2015-2018)
SELECT
  COUNT(*) AS total_line_items,
  COUNT(DISTINCT `Order ID`) AS unique_orders,
  COUNT(DISTINCT `Customer ID`) AS unique_customers,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(AVG(Sales), 2) AS avg_line_sales
FROM superstore_sales;

-- 2. Category Performance
SELECT
  Category,
  COUNT(DISTINCT `Order ID`) AS orders,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (), 2) AS sales_share_pct
FROM superstore_sales
GROUP BY Category
ORDER BY total_sales DESC;

-- 3. Region Performance
SELECT
  Region,
  COUNT(DISTINCT `Order ID`) AS orders,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (), 2) AS sales_share_pct
FROM superstore_sales
GROUP BY Region
ORDER BY total_sales DESC;

-- 4. Monthly Sales Trend (DD/MM/YYYY -> YYYY-MM)
SELECT
  DATE_FORMAT(STR_TO_DATE(`Order Date`, '%d/%m/%Y'), '%Y-%m') AS year_month,
  COUNT(DISTINCT `Order ID`) AS orders,
  ROUND(SUM(Sales), 2) AS total_sales
FROM superstore_sales
GROUP BY year_month
ORDER BY year_month;
