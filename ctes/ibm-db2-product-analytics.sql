-- IBM db2 Product Analytics
-- Histogram of unique queries run per employee in Q3 2023, including those
-- who ran none.
-- Concepts: aggregation, ctes, joins, subqueries
-- Source: DataLemur (https://datalemur.com/questions/sql-ibm-db2-product-analytics)

WITH frst AS (SELECT e.employee_id,
count(query_id) as unique_queries
FROM employees e
LEFT JOIN queries q ON q.employee_id = e.employee_id
AND query_starttime >= '2023-07-01' AND query_starttime < '2023-10-1'
GROUP BY e.employee_id
ORDER BY unique_queries)
SELECT unique_queries, count(employee_id) as employee_count FROM frst
GROUP BY unique_queries
