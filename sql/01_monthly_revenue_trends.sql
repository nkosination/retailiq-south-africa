-- ============================================================
-- RETAILIQ SOUTH AFRICA
-- ANALYSIS 1: MONTHLY REVENUE TRENDS
-- ============================================================

-- Objective:
-- Analyse monthly revenue trends across the dataset.
-- Compare positive revenue, negative revenue and net revenue.
-- Count distinct invoices per month.

SELECT
    DATE_TRUNC('month', invoice_date)::DATE AS sales_month,
    COUNT(DISTINCT invoice) AS total_invoices,

    ROUND(
        SUM(line_revenue) FILTER (WHERE line_revenue > 0),
        2
    ) AS positive_revenue,

    ROUND(
        SUM(line_revenue) FILTER (WHERE line_revenue < 0),
        2
    ) AS negative_revenue,

    ROUND(
        SUM(line_revenue),
        2
    ) AS net_revenue

FROM staging.online_retail

GROUP BY DATE_TRUNC('month', invoice_date)

ORDER BY sales_month;