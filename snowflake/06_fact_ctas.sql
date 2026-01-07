CREATE OR REPLACE TABLE sales_fact AS
SELECT
    o.order_id,
    o.customer_id,
    o.product_id,
    o.order_date,
    o.amount,
    c.country,
    p.category
FROM SALES_DWH.RAW.orders_raw o
LEFT JOIN SALES_DWH.CURATED.customers c
  ON o.customer_id = c.customer_id
LEFT JOIN SALES_DWH.CURATED.products p
  ON o.product_id = p.product_id;

