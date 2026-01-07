-- =========================================
-- Step 9: Clustering (performance feature)
-- =========================================

ALTER TABLE SALES_DWH.CURATED.sales_fact
CLUSTER BY (order_date, country);

-- =========================================
-- Step 10: Stream (CDC simulation)
-- =========================================

CREATE OR REPLACE STREAM SALES_DWH.RAW.orders_raw_stream
ON TABLE SALES_DWH.RAW.orders_raw
APPEND_ONLY = FALSE;

-- =========================================
-- Step 11: Task (scheduled ETL)
-- =========================================

CREATE OR REPLACE TABLE SALES_DWH.CURATED.sales_fact_delta
LIKE SALES_DWH.CURATED.sales_fact;

CREATE OR REPLACE TASK SALES_DWH.CURATED.sales_fact_task
WAREHOUSE = MIGRATION_WH
SCHEDULE = '5 MINUTE'
AS
INSERT INTO SALES_DWH.CURATED.sales_fact_delta
SELECT
    o.order_id,
    o.customer_id,
    o.product_id,
    o.order_date,
    o.amount,
    c.country,
    p.category
FROM SALES_DWH.RAW.orders_raw_stream o
JOIN SALES_DWH.CURATED.customers c
  ON o.customer_id = c.customer_id
JOIN SALES_DWH.CURATED.products p
  ON o.product_id = p.product_id;

ALTER TASK SALES_DWH.CURATED.sales_fact_task RESUME;

