# Global Payments Ecosystem – Strategic Business Analysis

**Author:** Karan Chaudhari | **Date:** December 2025  
**Tools:** Python · SQL · Tableau · Excel

---

## Business Problem
A global payments network lacked visibility into regional performance gaps, fee pricing anomalies, and product penetration disparities. Leadership needed a structured analytical framework to identify growth opportunities and fix operational breakdowns.

## Project Structure

```
global-payments-analysis/
├── dashboard/
│   └── dashboard_guide.md      ← Tableau/Power BI specs & KPI definitions
├── data/
│   └── README.md               ← Run python/analysis.py to generate CSVs
├── python/
│   └── analysis.py             ← Full ETL + KPI + gap analysis pipeline
├── sql/
│   └── queries.sql             ← 7 production-ready SQL queries
└── README.md
```

## Key Findings
1. **Pricing Inconsistency** — Latin America fee rates 30–80% above global average
2. **Growth Opportunity** — Digital Wallet penetration lowest in Latin America & Europe
3. **Operational Efficiency** — Asia Pacific leads processing speed; LATAM & NA lag
4. **Failure Rate** — Flagged transactions concentrated in specific product-region combos
5. **Revenue Concentration** — ~35% volume in North America; diversification needed

## How to Run

```bash
pip install pandas numpy
cd python
python analysis.py
# → CSVs exported to /data/  →  load into Tableau or Power BI
```

## Skills Demonstrated
SQL · Python (Pandas, NumPy) · ETL Design · KPI Development · Gap Analysis · Statistical Benchmarking · Stakeholder Reporting · Executive Presentations
