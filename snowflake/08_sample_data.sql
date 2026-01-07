INSERT INTO SALES_DWH.CURATED.customers
SELECT
    seq4() + 1 AS customer_id,
    'Customer_' || (seq4() + 1) AS customer_name,
    CASE MOD(seq4(), 5)
        WHEN 0 THEN 'US'
        WHEN 1 THEN 'DE'
        WHEN 2 THEN 'IN'
        WHEN 3 THEN 'UK'
        ELSE 'CA'
    END AS country
FROM TABLE(GENERATOR(ROWCOUNT => 100000));


INSERT INTO SALES_DWH.CURATED.products
SELECT
    seq4() + 1 AS product_id,
    'Product_' || (seq4() + 1) AS product_name,
    CASE MOD(seq4(), 4)
        WHEN 0 THEN 'Gadgets'
        WHEN 1 THEN 'Accessories'
        WHEN 2 THEN 'Services'
        ELSE 'Software'
    END AS category
FROM TABLE(GENERATOR(ROWCOUNT => 10000));


INSERT INTO SALES_DWH.RAW.orders_raw
SELECT
    seq4() + 1 AS order_id,
    UNIFORM(1, 100000, RANDOM()) AS customer_id,
    UNIFORM(1, 10000, RANDOM()) AS product_id,
    DATEADD(
        day,
        -UNIFORM(0, 365, RANDOM()),
        CURRENT_DATE()
    ) AS order_date,
    ROUND(UNIFORM(10, 500, RANDOM())::NUMBER, 2) AS amount,
    DATEADD(
        second,
        -UNIFORM(0, 86400, RANDOM()),
        CURRENT_TIMESTAMP()
    ) AS updated_at
FROM TABLE(GENERATOR(ROWCOUNT => 5000000));


CREATE OR REPLACE TABLE SALES_DWH.CURATED.sales_fact AS
SELECT
    o.order_id,
    o.customer_id,
    o.product_id,
    o.order_date,
    o.amount,
    c.country,
    p.category
FROM SALES_DWH.RAW.orders_raw o
JOIN SALES_DWH.CURATED.customers c
  ON o.customer_id = c.customer_id
JOIN SALES_DWH.CURATED.products p
  ON o.product_id = p.product_id;


SELECT COUNT(*) FROM SALES_DWH.CURATED.customers;
SELECT COUNT(*) FROM SALES_DWH.CURATED.products;
SELECT COUNT(*) FROM SALES_DWH.RAW.orders_raw;
SELECT COUNT(*) FROM SALES_DWH.CURATED.sales_fact;


