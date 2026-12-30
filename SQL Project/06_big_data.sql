DELETE FROM stg_sales WHERE CAST(order_id AS INTEGER) >= 2000;

WITH RECURSIVE n(i) AS (
  SELECT 1
  UNION ALL
  SELECT i + 1 FROM n WHERE i < 500
),
customers(id, name, city) AS (
  VALUES (0,'Asha Rao','Chennai'), (1,'Vikram Shah','Mumbai'),
         (2,'Meena Iyer','Bengaluru'), (3,'Ravi Kumar','Vellore'),
         (4,'Sara Khan','Delhi')
),
products(id, product, category, price) AS (
  VALUES (0,'Laptop','Electronics',55000), (1,'Mouse','Electronics',600),
         (2,'Desk','Furniture',7000), (3,'Chair','Furniture',2500)
)
INSERT INTO stg_sales
SELECT 2000 + i, date('2026-01-01', '+' || (i * 17 % 365) || ' days'),
       c.name, c.city, p.product, p.category, 1 + i % 3, p.price
FROM n
JOIN customers c ON c.id = (i * 7 + i / 5) % 5
JOIN products p ON p.id = (i * 3 + i / 7) % 4;