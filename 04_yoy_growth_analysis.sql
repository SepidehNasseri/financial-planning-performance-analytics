-- Compare each 2025 month with the same month in 2024.
-- The extracted dataset contains 24 consecutive months, so LAG(...,12) aligns years.
WITH monthly AS (
  SELECT
    DATE_TRUNC(DATE(created_at), MONTH) AS month,
    SUM(sale_price) AS revenue,
    COUNT(*) AS units_sold
  FROM `bigquery-public-data.thelook_ecommerce.order_items`
  WHERE status = 'Complete'
    AND DATE(created_at) >= '2024-01-01'
    AND DATE(created_at) < '2026-01-01'
  GROUP BY month
),
comparison AS (
  SELECT
    *,
    LAG(revenue, 12) OVER (ORDER BY month) AS prior_year_revenue,
    LAG(units_sold, 12) OVER (ORDER BY month) AS prior_year_units
  FROM monthly
)
SELECT
  month,
  ROUND(revenue, 2) AS revenue,
  ROUND(prior_year_revenue, 2) AS prior_year_revenue,
  ROUND(100 * SAFE_DIVIDE(revenue - prior_year_revenue, prior_year_revenue), 2)
    AS revenue_yoy_pct,
  ROUND(100 * SAFE_DIVIDE(units_sold - prior_year_units, prior_year_units), 2)
    AS units_yoy_pct
FROM comparison
WHERE EXTRACT(YEAR FROM month) = 2025
ORDER BY month;
