DROP TABLE IF EXISTS rejected_sales;

CREATE TABLE rejected_sales AS
SELECT *, 'Missing quantity' AS reason
FROM stg_sales
WHERE TRIM(COALESCE(quantity, '')) = '';

SELECT * FROM rejected_sales;