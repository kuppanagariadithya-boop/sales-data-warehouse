-- Clean the data, then build a star schema (assumes one city per customer)
DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_customer;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_date;
DROP VIEW IF EXISTS clean_sales;

CREATE VIEW clean_sales AS
SELECT DISTINCT CAST(order_id AS INTEGER) AS order_id, order_date,
  LOWER(TRIM(customer)) AS customer, LOWER(TRIM(city)) AS city,
  TRIM(product) AS product, TRIM(category) AS category,
  CAST(quantity AS INTEGER) AS quantity, CAST(unit_price AS REAL) AS unit_price
FROM stg_sales
WHERE TRIM(quantity) <> '';

CREATE TABLE dim_customer (customer_key INTEGER PRIMARY KEY, name TEXT UNIQUE, city TEXT);
CREATE TABLE dim_product (product_key INTEGER PRIMARY KEY, name TEXT UNIQUE, category TEXT);
CREATE TABLE dim_date (date_key TEXT PRIMARY KEY, year INTEGER, month INTEGER);
CREATE TABLE fact_sales (
  order_id INTEGER,
  date_key TEXT REFERENCES dim_date,
  customer_key INTEGER REFERENCES dim_customer,
  product_key INTEGER REFERENCES dim_product,
  quantity INTEGER,
  revenue REAL);

INSERT INTO dim_customer (name, city) SELECT DISTINCT customer, city FROM clean_sales;
INSERT INTO dim_product (name, category) SELECT DISTINCT product, category FROM clean_sales;
INSERT INTO dim_date
SELECT DISTINCT order_date, CAST(strftime('%Y', order_date) AS INTEGER),
  CAST(strftime('%m', order_date) AS INTEGER) FROM clean_sales;
INSERT INTO fact_sales
SELECT s.order_id, s.order_date, c.customer_key, p.product_key,
  s.quantity, s.quantity * s.unit_price
FROM clean_sales s
JOIN dim_customer c ON c.name = s.customer
JOIN dim_product p ON p.name = s.product;