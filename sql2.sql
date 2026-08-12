-- Active: 1771784571765@@127.0.0.1@3306@ecommerce_analytics

-- ORDER BY — Sort Your Data
SELECT * FROM master_sales;

SELECT DISTINCT COUNT(DISTINCT sku),day_of_week FROM master_sales GROUP BY day_of_week;