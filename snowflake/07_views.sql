USE SCHEMA SALES_DWH.ANALYTICS;

CREATE VIEW sales_summary_v AS
SELECT
    country,
    category,
    COUNT(order_id) AS total_orders,
    SUM(amount) AS total_revenue
FROM SALES_DWH.CURATED.sales_fact
GROUP BY country, category;

