# Financial Planning & Performance Analytics

An independent FP&A portfolio project using BigQuery SQL and Google Sheets to analyze e-commerce performance, build a driver-based budget, explain financial variances, and evaluate forecast and investment scenarios.

## Business questions

- How did sales, cost of goods sold (COGS), and gross profit evolve between 2024 and 2025?
- Which volume, selling-price/mix, and unit-cost effects explain the gap between the 2025 budget and actual performance?
- How sensitive is the 2026 outlook to growth, pricing, and cost assumptions?
- What incremental revenue lift is needed to support a hypothetical investment?

## Data and workflow

The source is **theLook eCommerce**, a public synthetic dataset in BigQuery (`bigquery-public-data.thelook_ecommerce`). The analysis uses completed order items and their linked inventory costs, aggregated by order-creation month for January 2024–December 2025.

1. Inspect table schemas and order statuses.
2. Check join cardinality, missing prices, and missing costs. At the time of extraction, the all-period check returned 45,631 unique completed order items, with no unmatched inventory records or missing prices/costs.
3. Aggregate monthly orders, units, revenue, COGS, gross profit, and gross margin; calculate year-over-year growth using CTEs and window functions.
4. Export 24 monthly aggregates to Google Sheets; build a 2025 budget from the corresponding 2024 months and compare it with 2025 actuals.
5. Decompose the differences into volume, price/mix and unit-cost effects; reconcile both the revenue and gross-profit bridges.
6. Build downside, base and upside forecasts for 2026 and a separate three-year hypothetical investment case. Summarize the outputs in a dashboard.

## FY 2025 performance

All currency amounts are shown in dollars.

| Metric | Actual | Illustrative budget | Variance |
| --- | ---: | ---: | ---: |
| Revenue | $552,371.59 | $504,519.40 | +$47,852.19 |
| COGS | $265,708.80 | $245,186.82 | -$20,521.98 favorable variance |
| Gross profit | $286,662.79 | $259,332.58 | +$27,330.21 |
| Units sold | 9,435 | 8,341 | +1,094 |
| Gross margin | 51.90% | 51.40% | +0.49 percentage points |

Revenue grew **39.61%** year over year and exceeded the hypothetical budget by **9.48%**. The budget assumes 25% unit growth, 2% selling-price growth and 3% unit-cost growth relative to each corresponding 2024 month.

### Revenue and gross-profit drivers

| Driver | FY 2025 effect |
| --- | ---: |
| Revenue volume | +$66,041.59 |
| Revenue price/mix | -$18,189.39 |
| COGS volume (favorable convention) | -$32,105.76 |
| COGS unit cost (favorable convention) | +$11,583.78 |
| Gross profit vs. budget | +$27,330.21 |

The bridge uses monthly budget selling price and unit cost for volume effects, and actual volume for price/mix and unit-cost effects. Positive values are favorable. Independent cent-level rounding can cause a small display difference; the underlying monthly reconciliation checks are zero.

Volume was the main positive revenue driver. October missed revenue budget by 9.49% despite units being close to plan (862 actual versus 860 budget); the negative average selling-price/mix effect was the main modeled driver. The aggregate cannot distinguish a pure price change from changes in product mix; further category-level analysis would be needed.

## 2026 scenario forecast

A retrospective planning exercise using 2025 as the baseline, not a forecast of actual results issued in 2025.

| Scenario | Unit growth | ASP growth | Unit cost growth | Revenue | Gross profit | Gross margin |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Downside | 10% | -3% | 5% | $589,409 | $282,500 | 47.93% |
| Base case | 20% | 1% | 3% | $669,474 | $341,058 | 50.94% |
| Upside | 30% | 3% | 2% | $739,656 | $387,311 | 52.36% |

The forecast uses annual 2025 units, weighted average selling price and weighted unit cost. Forecast quantities are rounded to whole units.

## Hypothetical investment evaluation

The model uses the same base-case 2026 revenue and gross margin for each investment scenario and varies incremental revenue lift (3%, 8%, 12%). It assumes a $20,000 initial outlay, $5,000 annual incremental operating expense, a 10% discount rate, and three equal annual net benefits.

| Scenario | Revenue lift | Year-one ROI | 3-year NPV | 3-year IRR | Simple payback |
| --- | ---: | ---: | ---: | ---: | ---: |
| Downside | 3% | -73.84% | -$6,989 | -11.20% | 45.87 months* |
| Base case | 8% | 11.42% | $35,419 | 96.81% | 10.77 months |
| Upside | 12% | 79.63% | $69,345 | 170.57% | 6.68 months |

*Downside does not pay back within the modeled 36-month horizon; 45.87 months is an extrapolation assuming net benefits continue. Payback assumes uniform monthly accrual, while NPV and IRR use annual end-of-year cash flows. Year-one ROI subtracts the initial investment from the first annual net benefit and divides by the initial investment. The unusually high IRRs are conditional on the illustrative assumptions, not observed returns. Taxes, working capital and additional cash-flow timing effects are excluded.

## Business implications

- Investigate selling price and category mix, particularly in February and October, before changing pricing assumptions.
- Monitor unit-volume growth and unit economics together; higher revenue is not sufficient to protect margin.
- Validate the assumed incremental lift and cost of the investment with measurable evidence before committing resources in a real business setting.

## Repository contents

| File | Contents |
| --- | --- |
| `01_data_exploration.sql` | Schema discovery and status profiling |
| `02_data_quality.sql` | Join and completeness checks |
| `03_monthly_financial_performance.sql` | Monthly financial metrics |
| `04_yoy_growth_analysis.sql` | Year-over-year revenue and unit growth |
| `monthly_financial_performance.csv` | Aggregated 24-month extract |
| `Financial Planning & Performance Analytics.xlsx` | Formula-based financial model and two-chart dashboard exported from Google Sheets |

The workbook includes Monthly_Actuals, Assumptions, Budget_vs_Actual, Forecast_2026, Investment_ROI, and Dashboard.

## Reproduce and explore

Run the SQL files in BigQuery Standard SQL in numerical order. The CSV contains the snapshot used in the financial model; public dataset contents can change over time. Use the workbook to inspect the source aggregates, budget drivers, variance checks, scenario formulas, cash flows and dashboard. The monthly date keys are calendar-month starts, and the CSV gross-margin column is expressed on a 0–100 scale, not a decimal ratio.

## Scope and limitations

This is an independent analytical case study using public synthetic data, not Google internal data, employer records, audited financial statements, or a deployed production pipeline. Status reflects the source snapshot; completed items are grouped by order creation date rather than accounting revenue-recognition date. Gross profit includes inventory costs but does not represent net operating profit. The budget and scenarios are illustrative planning assumptions; no actual 2026 results were used.
