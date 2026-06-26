-- Swapped Food Delivery
-- Fix an off-by-one swap by exchanging each item with its neighbour, leaving
-- a trailing odd row in place.
-- Concepts: conditional-logic, ctes, subqueries, window-functions
-- Source: DataLemur (https://datalemur.com/questions/sql-swapped-food-delivery)

WITH cte AS (SELECT *,
ROW_NUMBER() OVER(
ORDER BY order_id
) as rn
FROM orders)

SELECT order_id,
COALESCE(CASE
WHEN rn % 2 = 1 THEN LEAD(item) OVER(ORDER BY order_id)
ELSE LAG(item) OVER(ORDER BY order_id)
END,item) as items
FROM cte
