-- Cities With Completed Trades
-- Find the top 3 cities by number of completed trade orders.
-- Concepts: aggregation, joins
-- Source: DataLemur (https://datalemur.com/questions/completed-trades)

SELECT city, count(order_id) as total_orders
FROM trades t
JOIN users u ON t.user_id = u.user_id
WHERE status LIKE 'Completed'
GROUP BY city
ORDER BY total_orders DESC
LIMIT 3;
