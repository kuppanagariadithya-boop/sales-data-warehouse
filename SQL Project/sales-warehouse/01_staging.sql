-- Raw, messy data, loaded as text
DROP TABLE IF EXISTS stg_sales;
CREATE TABLE stg_sales (order_id TEXT, order_date TEXT, customer TEXT, city TEXT,
  product TEXT, category TEXT, quantity TEXT, unit_price TEXT);

INSERT INTO stg_sales VALUES
('1001','2026-01-05','  Asha Rao ','chennai','Laptop','Electronics','1','55000'),
('1002','2026-01-18','Vikram Shah','Mumbai','Mouse','Electronics','2','600'),
('1002','2026-01-18','Vikram Shah','Mumbai','Mouse','Electronics','2','600'), -- duplicate
('1003','2026-02-02','asha rao','Chennai','Desk','Furniture','1','7000'),
('1004','2026-02-20','Meena Iyer','BENGALURU','Chair','Furniture','4','2500'),
('1005','2026-03-03','Vikram Shah','mumbai','Laptop','Electronics','1','54000'),
('1006','2026-03-15','Meena Iyer','Bengaluru','Mouse','Electronics','','600'), -- missing quantity
('1007','2026-03-28','Asha Rao','Chennai','Chair','Furniture','2','2500');