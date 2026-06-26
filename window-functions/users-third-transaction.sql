-- User's Third Transaction
-- Return each user's third transaction (user id, spend, date).
-- Concepts: ctes, subqueries, window-functions
-- Source: DataLemur (https://datalemur.com/questions/sql-third-transaction)

WITH a AS (SELECT user_id,spend,transaction_date, rank() OVER(
PARTITION BY user_id
ORDER BY transaction_date) rn
FROM transactions)
SELECT user_id, spend, transaction_date FROM a
WHERE rn = 3;
