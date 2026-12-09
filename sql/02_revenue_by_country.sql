
-- ============================================================
-- RETAILIQ SOUTH AFRICA
-- ANALYSIS 02: REVENUE BY COUNTRY
-- Dataset: UCI Online Retail II
-- Database: retailiq
-- Table: staging.online_retail
-- ============================================================


-- ============================================================
-- QUERY 1: REVENUE AND TRANSACTION ACTIVITY BY COUNTRY
--
-- Objective:
-- Compare country-level transaction activity and revenue.
-- ============================================================

SELECT
    country,

    COUNT(DISTINCT invoice) AS total_invoices,

    COUNT(*) AS transaction_lines,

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

FROM staging.online_retail

GROUP BY country

ORDER BY net_revenue DESC;


-- ============================================================
-- QUERY 2: COUNTRY REVENUE CONTRIBUTION
--
-- Objective:
-- Calculate each country's percentage contribution to
-- total dataset net transaction revenue.
--
-- SUM(SUM(line_revenue)) OVER () calculates the total
-- revenue across all country groups.
-- ============================================================

SELECT
    country,

    ROUND(
        SUM(line_revenue), 2
    ) AS net_revenue,

    ROUND(
        SUM(line_revenue) * 100.0 /
        SUM(SUM(line_revenue)) OVER (),
        2
    ) AS revenue_contribution_pct

FROM staging.online_retail

GROUP BY country

ORDER BY net_revenue DESC;


-- ============================================================
-- END OF ANALYSIS 02
-- ============================================================
