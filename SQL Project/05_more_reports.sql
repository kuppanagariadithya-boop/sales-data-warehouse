-- 1. Revenue by city
SELECT c.city, SUM(f.revenue) AS revenue
FROM fact_sales f
JOIN dim_customer c USING (customer_key)
GROUP BY c.city
ORDER BY revenue DESC;

-- 2. Running total by month
WITH m AS (
  SELECT d.year, d.month, SUM(f.revenue) AS revenue
  FROM fact_sales f
  JOIN dim_date d USING (date_key)
  GROUP BY d.year, d.month
)
SELECT year, month, revenue,
  SUM(revenue) OVER (ORDER BY year, month) AS running_total
FROM m
ORDER BY year, month;