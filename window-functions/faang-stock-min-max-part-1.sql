-- FAANG Stock Min-Max (Part 1)
-- Per ticker, the month with the highest and the month with the lowest
-- opening price.
-- Concepts: aggregation, conditional-logic, ctes, date-and-string, subqueries, window-functions
-- Source: DataLemur (https://datalemur.com/questions/sql-bloomberg-stock-min-max-1)

WITH ranked AS (
SELECT
ticker,
TO_CHAR(date, 'Mon-YYYY') AS mth,
open,
ROW_NUMBER() OVER (
PARTITION BY ticker
ORDER BY open DESC
) AS rn_high,
ROW_NUMBER() OVER (
PARTITION BY ticker
ORDER BY open ASC
) AS rn_low
FROM stock_prices
)

SELECT
ticker,
MAX(CASE WHEN rn_high = 1 THEN mth END) AS highest_mth,
MAX(CASE WHEN rn_high = 1 THEN open END) AS highest_open,
MAX(CASE WHEN rn_low = 1 THEN mth END) AS lowest_mth,
MAX(CASE WHEN rn_low = 1 THEN open END) AS lowest_open
FROM ranked
GROUP BY ticker;
