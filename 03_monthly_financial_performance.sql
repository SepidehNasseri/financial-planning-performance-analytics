-- Monthly financial metrics: January 2024 through December 2025.
-- Month is the item order-creation month, not a formal accounting recognition date.
SELECT
  DATE_TRUNC(DATE(oi.created_at), MONTH) AS month,
  COUNT(DISTINCT oi.order_id) AS total_orders,
  COUNT(*) AS units_sold,
  ROUND(SUM(oi.sale_price), 2) AS revenue,
  ROUND(SUM(ii.cost), 2) AS cogs,
  ROUND(SUM(oi.sale_price - ii.cost), 2) AS gross_profit,
  ROUND(
    100 * SAFE_DIVIDE(
      SUM(oi.sale_price - ii.cost),
      SUM(oi.sale_price)
    ), 2
  ) AS gross_margin_pct
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` AS ii
  ON oi.inventory_item_id = ii.id
WHERE oi.status = 'Complete'
  AND DATE(oi.created_at) >= '2024-01-01'
  AND DATE(oi.created_at) < '2026-01-01'
GROUP BY month
ORDER BY month;
