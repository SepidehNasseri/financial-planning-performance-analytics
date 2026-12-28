-- BigQuery Standard SQL
-- Inspect the public synthetic e-commerce dataset and its order status values.
SELECT table_name
FROM `bigquery-public-data.thelook_ecommerce.INFORMATION_SCHEMA.TABLES`
ORDER BY table_name;

SELECT table_name, column_name, data_type
FROM `bigquery-public-data.thelook_ecommerce.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name IN ('order_items', 'products', 'inventory_items', 'orders')
ORDER BY table_name, ordinal_position;

SELECT
  status,
  COUNT(*) AS total_items,
  MIN(DATE(created_at)) AS first_date,
  MAX(DATE(created_at)) AS last_date
FROM `bigquery-public-data.thelook_ecommerce.order_items`
GROUP BY status
ORDER BY total_items DESC;
