USE SCHEMA SALES_DWH.CURATED;

CREATE TABLE customers (
    customer_id INTEGER,
    customer_name STRING,
    country STRING
);

CREATE TABLE products (
    product_id INTEGER,
    product_name STRING,
    category STRING
);

