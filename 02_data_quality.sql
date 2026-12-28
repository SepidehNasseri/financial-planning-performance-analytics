-- Validate the join grain and completeness for completed order items.
-- This quality check covers all dates, not just the financial analysis window.
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT oi.id) AS unique_items,
  COUNTIF(ii.id IS NULL) AS unmatched_items,
  COUNTIF(oi.sale_price IS NULL) AS missing_prices,
  COUNTIF(ii.cost IS NULL) AS missing_costs
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` AS ii
  ON oi.inventory_item_id = ii.id
WHERE oi.status = 'Complete';
