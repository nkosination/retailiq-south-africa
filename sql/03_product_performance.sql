
-- ============================================================
-- RETAILIQ SOUTH AFRICA
-- ANALYSIS 03: PRODUCT PERFORMANCE
-- Dataset: UCI Online Retail II
-- Database: retailiq
-- Table: staging.online_retail
-- ============================================================


-- ============================================================
-- QUERY 1: TOP 10 PRODUCTS BY GROSS QUANTITY
--
-- Objective:
-- Identify the products with the highest total positive
-- quantities, while separately measuring negative quantities.
--
-- Product descriptions are selected using the most frequent
-- description associated with each stock code.
-- ============================================================

WITH product_descriptions AS (

    SELECT
        stock_code,
        description,

        COUNT(*) AS description_frequency,

        ROW_NUMBER() OVER (
            PARTITION BY stock_code
            ORDER BY COUNT(*) DESC, description
        ) AS description_rank

    FROM staging.online_retail

    WHERE stock_code IS NOT NULL
      AND description IS NOT NULL

    GROUP BY stock_code, description
),

product_metrics AS (

    SELECT
        stock_code,

        COUNT(*) AS transaction_lines,

        SUM(quantity) FILTER (
            WHERE quantity > 0
        ) AS gross_units_sold,

        ABS(
            SUM(quantity) FILTER (
                WHERE quantity < 0
            )
        ) AS units_in_negative_quantity_lines,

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

    FROM staging.online_retail

    WHERE stock_code IS NOT NULL

    GROUP BY stock_code
)

SELECT
    pm.stock_code,
    pd.description AS product_description,
    pm.transaction_lines,
    pm.gross_units_sold,
    pm.units_in_negative_quantity_lines,
    pm.net_quantity,
    pm.positive_revenue,
    pm.negative_revenue,
    pm.net_revenue

FROM product_metrics pm

LEFT JOIN product_descriptions pd
    ON pm.stock_code = pd.stock_code
   AND pd.description_rank = 1

ORDER BY pm.gross_units_sold DESC NULLS LAST

LIMIT 10;


-- ============================================================
-- QUERY 2: TOP 10 PRODUCTS BY NET REVENUE
--
-- Objective:
-- Identify the highest-revenue product codes.
--
-- DOT and POST are excluded because they represent identified
-- postage-related codes rather than ordinary product items.
-- ============================================================

WITH product_descriptions AS (

    SELECT
        stock_code,
        description,

        COUNT(*) AS description_frequency,

        ROW_NUMBER() OVER (
            PARTITION BY stock_code
            ORDER BY COUNT(*) DESC, description
        ) AS description_rank

    FROM staging.online_retail

    WHERE stock_code IS NOT NULL
      AND description IS NOT NULL

    GROUP BY stock_code, description
),

product_metrics AS (

    SELECT
        stock_code,

        COUNT(*) AS transaction_lines,

        SUM(quantity) FILTER (
            WHERE quantity > 0
        ) AS gross_units_sold,

        ABS(
            SUM(quantity) FILTER (
                WHERE quantity < 0
            )
        ) AS units_in_negative_quantity_lines,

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

    FROM staging.online_retail

    WHERE stock_code IS NOT NULL

    GROUP BY stock_code
)

SELECT
    pm.stock_code,
    pd.description AS product_description,
    pm.transaction_lines,
    pm.gross_units_sold,
    pm.units_in_negative_quantity_lines,
    pm.net_quantity,
    pm.positive_revenue,
    pm.negative_revenue,
    pm.net_revenue

FROM product_metrics pm

LEFT JOIN product_descriptions pd
    ON pm.stock_code = pd.stock_code
   AND pd.description_rank = 1

WHERE pm.stock_code NOT IN ('DOT', 'POST')

ORDER BY pm.net_revenue DESC NULLS LAST

LIMIT 10;


-- ============================================================
-- QUERY 3: PRODUCT DESCRIPTION INCONSISTENCIES
--
-- Objective:
-- Identify stock codes associated with multiple descriptions.
-- This helps investigate product master-data inconsistencies.
-- ============================================================

SELECT
    stock_code,
    description,

    COUNT(*) AS transaction_lines,

    SUM(quantity) AS total_quantity,

    ROUND(
        SUM(line_revenue), 2
    ) AS total_revenue

FROM staging.online_retail

WHERE stock_code IS NOT NULL
  AND description IS NOT NULL

GROUP BY
    stock_code,
    description

ORDER BY
    stock_code,
    transaction_lines DESC;


-- ============================================================
-- QUERY 4: DESCRIPTION VARIATIONS FOR SELECTED PRODUCTS
--
-- Objective:
-- Inspect the description variations found for the products
-- identified during the initial investigation.
-- ============================================================

SELECT
    stock_code,
    description,

    COUNT(*) AS transaction_lines,

    SUM(quantity) AS total_quantity,

    ROUND(
        SUM(line_revenue), 2
    ) AS total_revenue

FROM staging.online_retail

WHERE stock_code IN (
    '21212',
    '22197',
    '84077',
    '84879',
    '85099B',
    '85123A'
)

GROUP BY
    stock_code,
    description

ORDER BY
    stock_code,
    transaction_lines DESC;


-- ============================================================
-- END OF ANALYSIS 03
-- ============================================================
