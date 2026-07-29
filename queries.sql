-- ============================================================
-- Global Payments Ecosystem – SQL Queries
-- Author : Karan Chaudhari | Date: December 2025
-- ============================================================

-- ── 1. REVENUE KPIs BY REGION ─────────────────────────────
SELECT
    region,
    COUNT(transaction_id)               AS total_transactions,
    ROUND(SUM(transaction_value), 2)    AS total_volume,
    ROUND(AVG(transaction_value), 2)    AS avg_transaction_value,
    ROUND(SUM(fee_charged), 2)          AS total_fees_collected
FROM transactions_clean
GROUP BY region
ORDER BY total_volume DESC;


-- ── 2. FAILURE RATE BY REGION ─────────────────────────────
SELECT
    region,
    COUNT(*)                                                        AS total_transactions,
    SUM(CASE WHEN status IN ('Failed', 'Flagged') THEN 1 ELSE 0 END) AS failed_flagged,
    ROUND(
        100.0 * SUM(CASE WHEN status IN ('Failed', 'Flagged') THEN 1 ELSE 0 END)
        / COUNT(*), 2
    )                                                               AS failure_rate_pct
FROM transactions_clean
GROUP BY region
ORDER BY failure_rate_pct DESC;


-- ── 3. FEE EFFICIENCY BENCHMARK ───────────────────────────
SELECT
    region,
    product_category,
    ROUND(AVG(fee_charged / transaction_value * 100), 4) AS avg_fee_pct
FROM transactions_clean
GROUP BY region, product_category
ORDER BY region, avg_fee_pct DESC;


-- ── 4. PRICING INCONSISTENCY DETECTION ───────────────────
WITH global_avg AS (
    SELECT AVG(fee_charged / transaction_value * 100) AS global_fee_pct
    FROM transactions_clean
),
regional_fees AS (
    SELECT
        region,
        AVG(fee_charged / transaction_value * 100) AS regional_fee_pct
    FROM transactions_clean
    GROUP BY region
)
SELECT
    r.region,
    ROUND(r.regional_fee_pct, 4)                               AS regional_fee_pct,
    ROUND(g.global_fee_pct, 4)                                 AS global_fee_pct,
    ROUND((r.regional_fee_pct - g.global_fee_pct)
          / g.global_fee_pct * 100, 2)                         AS deviation_pct,
    CASE
        WHEN ABS((r.regional_fee_pct - g.global_fee_pct)
                 / g.global_fee_pct * 100) > 20
        THEN 'PRICING INCONSISTENCY'
        ELSE 'Within tolerance'
    END                                                         AS flag
FROM regional_fees r
CROSS JOIN global_avg g
ORDER BY deviation_pct DESC;


-- ── 5. DIGITAL WALLET PENETRATION ────────────────────────
SELECT
    region,
    ROUND(100.0 * SUM(CASE WHEN product_category = 'Digital Wallet' THEN 1 ELSE 0 END)
          / COUNT(*), 2) AS digital_wallet_pct,
    COUNT(*)             AS total_transactions
FROM transactions_clean
GROUP BY region
ORDER BY digital_wallet_pct ASC;  -- lowest first = biggest opportunity


-- ── 6. PROCESSING SPEED BENCHMARK ────────────────────────
SELECT
    region,
    ROUND(AVG(processing_days), 2) AS avg_processing_days,
    MIN(processing_days)           AS min_days,
    MAX(processing_days)           AS max_days
FROM transactions_clean
GROUP BY region
ORDER BY avg_processing_days DESC;


-- ── 7. MONTHLY REVENUE TREND ──────────────────────────────
SELECT
    booking_year,
    booking_month,
    ROUND(SUM(transaction_value), 2) AS monthly_revenue,
    COUNT(*)                         AS transaction_count
FROM transactions_clean
WHERE status = 'Completed'
GROUP BY booking_year, booking_month
ORDER BY booking_year, booking_month;
