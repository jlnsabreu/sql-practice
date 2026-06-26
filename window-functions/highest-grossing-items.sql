-- Highest-Grossing Items
-- Top 2 highest-grossing products within each category in 2022.
-- Concepts: aggregation, ctes, subqueries, window-functions
-- Source: DataLemur (https://datalemur.com/questions/sql-highest-grossing)

WITH t1 AS (SELECT category, product, sum(spend) as total FROM product_spend
WHERE transaction_date > '2021-12-31' AND transaction_date < '2023-01-01'
GROUP BY category, product)

SELECT category, product, total_spent FROM (SELECT category, product, RANK() OVER (PARTITION BY category
ORDER BY total DESC) as rn, total as total_spent FROM t1) t2
WHERE rn IN (1,2);
