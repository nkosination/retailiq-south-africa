-- =====================================================
-- ANALYSIS 5: CUSTOMER PURCHASING BEHAVIOUR
-- QUERY 1: CUSTOMER-LEVEL METRICS
-- =====================================================

SELECT
    customer_id,
    COUNT(DISTINCT invoice) AS total_invoices,
    COUNT(*) AS transaction_lines,

    SUM(quantity) FILTER (
        WHERE quantity > 0
    ) AS gross_units_purchased,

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

    ROUND(SUM(line_revenue), 2) AS net_revenue,

    MIN(invoice_date) AS first_purchase_date,
    MAX(invoice_date) AS latest_purchase_date

FROM staging.online_retail

WHERE customer_id IS NOT NULL
  AND is_cancellation = FALSE

GROUP BY customer_id

ORDER BY net_revenue DESC;





-- =====================================================
-- QUERY 2: TOP 10 CUSTOMERS BY NET REVENUE
-- =====================================================

SELECT
    customer_id,
    COUNT(DISTINCT invoice) AS total_invoices,
    COUNT(*) AS transaction_lines,

    SUM(quantity) FILTER (
        WHERE quantity > 0
    ) AS gross_units_purchased,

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

    ROUND(SUM(line_revenue), 2) AS net_revenue,

    MIN(invoice_date) AS first_purchase_date,
    MAX(invoice_date) AS latest_purchase_date

FROM staging.online_retail

WHERE customer_id IS NOT NULL
  AND is_cancellation = FALSE

GROUP BY customer_id

ORDER BY net_revenue DESC

LIMIT 10;







-- =====================================================
-- QUERY 3: CUSTOMER REVENUE CONTRIBUTION
-- =====================================================

WITH customer_revenue AS (

    SELECT
        customer_id,
        SUM(line_revenue) AS net_revenue

    FROM staging.online_retail

    WHERE customer_id IS NOT NULL
      AND is_cancellation = FALSE

    GROUP BY customer_id
)

SELECT
    customer_id,

    ROUND(net_revenue, 2) AS net_revenue,

    ROUND(
        net_revenue * 100.0 /
        SUM(net_revenue) OVER (),
        2
    ) AS revenue_contribution_pct

FROM customer_revenue

ORDER BY net_revenue DESC;





-- =====================================================
-- QUERY 4: CUSTOMER PURCHASING-FREQUENCY SEGMENTATION
-- =====================================================

WITH customer_frequency AS (

    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS total_invoices,
        SUM(line_revenue) AS net_revenue

    FROM staging.online_retail

    WHERE customer_id IS NOT NULL
      AND is_cancellation = FALSE

    GROUP BY customer_id
),

customer_segments AS (

    SELECT
        customer_id,
        total_invoices,
        net_revenue,

        CASE
            WHEN total_invoices = 1
                THEN 'One-time'

            WHEN total_invoices BETWEEN 2 AND 5
                THEN 'Occasional'

            WHEN total_invoices BETWEEN 6 AND 20
                THEN 'Regular'

            WHEN total_invoices BETWEEN 21 AND 50
                THEN 'Frequent'

            ELSE 'Very frequent'
        END AS purchasing_segment

    FROM customer_frequency
)

SELECT
    purchasing_segment,

    COUNT(*) AS total_customers,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS customer_share_pct,

    ROUND(SUM(net_revenue), 2) AS total_net_revenue,

    ROUND(
        AVG(net_revenue), 2
    ) AS avg_revenue_per_customer,

    ROUND(
        AVG(total_invoices), 2
    ) AS avg_invoices_per_customer

FROM customer_segments

GROUP BY purchasing_segment

ORDER BY
    CASE purchasing_segment
        WHEN 'One-time' THEN 1
        WHEN 'Occasional' THEN 2
        WHEN 'Regular' THEN 3
        WHEN 'Frequent' THEN 4
        WHEN 'Very frequent' THEN 5
    END;





    -- =====================================================
-- QUERY 5: RFM CUSTOMER SCORING
-- =====================================================

WITH customer_rfm AS (

    SELECT
        customer_id,

        (
            DATE '2011-12-09' -
            MAX(invoice_date)::DATE
        ) AS recency_days,

        COUNT(DISTINCT invoice) AS frequency,

        SUM(line_revenue) AS monetary

    FROM staging.online_retail

    WHERE customer_id IS NOT NULL
      AND is_cancellation = FALSE

    GROUP BY customer_id
),

rfm_scores AS (

    SELECT
        customer_id,
        recency_days,
        frequency,
        monetary,

        NTILE(5) OVER (
            ORDER BY recency_days DESC
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS monetary_score

    FROM customer_rfm
)

SELECT
    customer_id,
    recency_days,
    frequency,
    ROUND(monetary, 2) AS monetary,

    recency_score,
    frequency_score,
    monetary_score,

    CONCAT(
        recency_score,
        frequency_score,
        monetary_score
    ) AS rfm_segment

FROM rfm_scores

ORDER BY
    recency_score DESC,
    frequency_score DESC,
    monetary_score DESC,
    monetary DESC;





    -- =====================================================
-- QUERY 6: RFM SEGMENT PERFORMANCE
-- =====================================================

WITH customer_rfm AS (

    SELECT
        customer_id,

        (
            DATE '2011-12-09' -
            MAX(invoice_date)::DATE
        ) AS recency_days,

        COUNT(DISTINCT invoice) AS frequency,

        SUM(line_revenue) AS monetary

    FROM staging.online_retail

    WHERE customer_id IS NOT NULL
      AND is_cancellation = FALSE

    GROUP BY customer_id
),

rfm_scores AS (

    SELECT
        customer_id,
        recency_days,
        frequency,
        monetary,

        NTILE(5) OVER (
            ORDER BY recency_days DESC
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS monetary_score

    FROM customer_rfm
),

rfm_segments AS (

    SELECT
        customer_id,
        frequency,
        monetary,

        CONCAT(
            recency_score,
            frequency_score,
            monetary_score
        ) AS rfm_segment

    FROM rfm_scores
)

SELECT
    rfm_segment,

    COUNT(*) AS total_customers,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS customer_share_pct,

    ROUND(
        SUM(monetary), 2
    ) AS total_net_revenue,

    ROUND(
        AVG(monetary), 2
    ) AS avg_customer_revenue,

    ROUND(
        AVG(frequency), 2
    ) AS avg_invoices_per_customer

FROM rfm_segments

GROUP BY rfm_segment

ORDER BY
    total_net_revenue DESC;