USE SCHEMA SALES_DWH.RAW;

CREATE TABLE orders_raw (
    order_id INTEGER,
    customer_id INTEGER,
    product_id INTEGER,
    order_date DATE,
    amount NUMBER(10,2),
    updated_at TIMESTAMP_NTZ
);

