-- 1. Monthly revenue and change from the previous month
WITH m AS (
  SELECT d.year, d.month, SUM(f.revenue) AS revenue
  FROM fact_sales f JOIN dim_date d USING (date_key)
  GROUP BY d.year, d.month)
SELECT *, revenue - LAG(revenue) OVER (ORDER BY year, month) AS change FROM m;

-- 2. Product rank within each category
SELECT p.category, p.name, SUM(f.revenue) AS revenue,
  RANK() OVER (PARTITION BY p.category ORDER BY SUM(f.revenue) DESC) AS position
FROM fact_sales f JOIN dim_product p USING (product_key)
GROUP BY p.category, p.name;

-- 3. Repeat customers
SELECT c.name, COUNT(DISTINCT f.order_id) AS orders, SUM(f.revenue) AS spent
FROM fact_sales f JOIN dim_customer c USING (customer_key)
GROUP BY c.customer_key
HAVING COUNT(DISTINCT f.order_id) > 1
ORDER BY spent DESC;