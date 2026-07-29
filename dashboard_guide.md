# Dashboard Guide – Global Payments Ecosystem

## Overview
This folder contains the Tableau / Power BI dashboard design specs and KPI definitions for the Global Payments Ecosystem analysis.

## Data Sources (from /data/)
| File | Description |
|---|---|
| `transactions_clean.csv` | Full cleaned dataset — 10,000 records, 11 features |
| `kpi_revenue_by_region.csv` | Revenue KPIs aggregated by region |
| `kpi_fee_efficiency.csv` | Fee efficiency benchmark by region × product |

## Recommended Dashboard Views

### View 1 — Executive Overview
- **KPIs:** Total volume, avg transaction value, failure rate, total fees collected
- **Chart:** Bar chart — revenue by region (sorted descending)
- **Filter:** Year, Region, Product Category

### View 2 — Pricing Inconsistency Heatmap
- **Chart:** Heatmap — fee_pct by region × product_category
- **Highlight:** Cells >20% above global average in red
- **Insight:** Latin America pricing outlier visible immediately

### View 3 — Growth Opportunity Matrix
- **Chart 1:** Horizontal bar — Digital Wallet penetration % by region
- **Chart 2:** Bubble chart — transaction volume vs. failure rate by region
- **Insight:** Low penetration + low failure rate = growth opportunity

### View 4 — Operational Efficiency
- **Chart:** Box plot — processing_days distribution by region
- **KPI:** Avg processing days vs. global benchmark
- **Alert:** Flag regions >1 std dev above average

### View 5 — Monthly Revenue Trend
- **Chart:** Line chart — monthly completed revenue (2024–2025)
- **Overlay:** ARIMA forecast line (6-month forward)
- **Insight:** Seasonality and growth trajectory visible

## KPI Definitions
| KPI | Formula | Target |
|---|---|---|
| Fee Efficiency | fee_charged / transaction_value × 100 | <5% |
| Failure Rate | (Failed + Flagged) / Total × 100 | <10% |
| Digital Wallet Penetration | DW transactions / Total transactions × 100 | >25% |
| Avg Processing Days | AVG(processing_days) | <4 days |
