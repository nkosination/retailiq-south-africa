
-- ============================================================
-- RETAILIQ SOUTH AFRICA
-- ANALYSIS 04: RETURNS AND CANCELLATIONS
-- Dataset: UCI Online Retail II
-- Database: retailiq
-- Table: staging.online_retail
-- ============================================================


-- ============================================================
-- QUERY 1: SUMMARY OF TRANSACTION FLAGS
-- Objective:
-- Count cancellations, negative-quantity records,
-- adjustments, zero-price records and negative-price records.
-- ============================================================

SELECT
    COUNT(*) AS total_transaction_lines,

    COUNT(*) FILTER (
        WHERE is_cancellation = TRUE
    ) AS cancellation_lines,

    COUNT(*) FILTER (
        WHERE is_return = TRUE
    ) AS return_lines,

    COUNT(*) FILTER (
        WHERE is_adjustment = TRUE
    ) AS adjustment_lines,

    COUNT(*) FILTER (
        WHERE is_zero_price = TRUE
    ) AS zero_price_lines,

    COUNT(*) FILTER (
        WHERE is_negative_price = TRUE
    ) AS negative_price_lines

FROM staging.online_retail;


-- ============================================================
-- QUERY 2: PERCENTAGE OF TRANSACTION LINES
-- Objective:
-- Measure the proportion of transaction lines associated
-- with each classification.
-- Note: Categories may overlap.
-- ============================================================

SELECT
    COUNT(*) AS total_transaction_lines,

    ROUND(
        COUNT(*) FILTER (
            WHERE is_cancellation = TRUE
        ) * 100.0 / COUNT(*),
        2
    ) AS cancellation_pct,

    ROUND(
        COUNT(*) FILTER (
            WHERE is_return = TRUE
        ) * 100.0 / COUNT(*),
        2
    ) AS return_pct,

    ROUND(
        COUNT(*) FILTER (
            WHERE is_adjustment = TRUE
        ) * 100.0 / COUNT(*),
        2
    ) AS adjustment_pct,

    ROUND(
        COUNT(*) FILTER (
            WHERE is_zero_price = TRUE
        ) * 100.0 / COUNT(*),
        2
    ) AS zero_price_pct,

    ROUND(
        COUNT(*) FILTER (
            WHERE is_negative_price = TRUE
        ) * 100.0 / COUNT(*),
        2
    ) AS negative_price_pct

FROM staging.online_retail;


-- ============================================================
-- QUERY 3: OVERLAP BETWEEN CANCELLATIONS AND RETURNS
-- Objective:
-- Determine whether cancellation and negative-quantity
-- classifications overlap.
-- ============================================================

SELECT
    COUNT(*) AS total_transaction_lines,

    COUNT(*) FILTER (
        WHERE is_cancellation = TRUE
          AND is_return = TRUE
    ) AS cancellation_and_return,

    COUNT(*) FILTER (
        WHERE is_cancellation = TRUE
          AND is_return = FALSE
    ) AS cancellation_only,

    COUNT(*) FILTER (
        WHERE is_cancellation = FALSE
          AND is_return = TRUE
    ) AS return_only,

    COUNT(*) FILTER (
        WHERE is_cancellation = FALSE
          AND is_return = FALSE
    ) AS neither

FROM staging.online_retail;


-- ============================================================
-- QUERY 4: FINANCIAL IMPACT BY TRANSACTION CLASSIFICATION
-- Objective:
-- Compare transaction lines, quantities and revenue across
-- four mutually exclusive cancellation/return categories.
-- ============================================================

WITH classified_transactions AS (

    SELECT
        CASE
            WHEN is_cancellation = TRUE
             AND is_return = TRUE
                THEN 'Cancellation and return'

            WHEN is_cancellation = TRUE
             AND is_return = FALSE
                THEN 'Cancellation only'

            WHEN is_cancellation = FALSE
             AND is_return = TRUE
                THEN 'Return only'

            ELSE 'Neither'
        END AS transaction_category,

        quantity,
        line_revenue

    FROM staging.online_retail
)

SELECT
    transaction_category,

    COUNT(*) AS transaction_lines,

    SUM(quantity) AS net_quantity,

    ROUND(
        SUM(line_revenue) FILTER (
            WHERE line_revenue > 0
        ), 2
    ) AS positive_revenue,

    ROUND(
        SUM(line_revenue) FILTER (
            WHERE line_revenue < 0
        ), 2
    ) AS negative_revenue,

    ROUND(
        SUM(line_revenue), 2
    ) AS net_revenue

FROM classified_transactions

GROUP BY transaction_category

ORDER BY net_revenue DESC;


-- ============================================================
-- QUERY 5: INVESTIGATION OF RETURN-ONLY RECORDS
-- Objective:
-- Investigate the 3,393 negative-quantity records that
-- are not classified as cancellations.
-- ============================================================

SELECT
    COUNT(*) AS total_lines,

    COUNT(*) FILTER (
        WHERE quantity < 0
    ) AS negative_quantity_lines,

    COUNT(*) FILTER (
        WHERE quantity > 0
    ) AS positive_quantity_lines,

    COUNT(*) FILTER (
        WHERE line_revenue < 0
    ) AS negative_revenue_lines,

    COUNT(*) FILTER (
        WHERE line_revenue > 0
    ) AS positive_revenue_lines,

    COUNT(*) FILTER (
        WHERE line_revenue = 0
    ) AS zero_revenue_lines,

    COUNT(*) FILTER (
        WHERE line_revenue IS NULL
    ) AS missing_revenue_lines,

    ROUND(
        SUM(line_revenue), 2
    ) AS total_net_revenue

FROM staging.online_retail

WHERE is_cancellation = FALSE
  AND is_return = TRUE;


-- ============================================================
-- QUERY 6: DESCRIPTION ANALYSIS OF RETURN-ONLY RECORDS
-- Objective:
-- Examine common descriptions associated with
-- negative-quantity records that are not cancellations.
-- ============================================================

SELECT
    description,

    COUNT(*) AS transaction_lines,

    COUNT(DISTINCT stock_code) AS unique_stock_codes,

    SUM(quantity) AS total_quantity,

    ROUND(
        SUM(line_revenue), 2
    ) AS total_revenue

FROM staging.online_retail

WHERE is_cancellation = FALSE
  AND is_return = TRUE

GROUP BY description

ORDER BY transaction_lines DESC

LIMIT 20;


-- ============================================================
-- END OF ANALYSIS 04
-- ============================================================
