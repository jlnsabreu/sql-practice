-- Signup Activation Rate
-- Activation rate: share of signups that were confirmed, rounded to 2
-- decimals.
-- Concepts: aggregation, conditional-logic, joins, subqueries
-- Source: DataLemur (https://datalemur.com/questions/signup-confirmation-rate)

SELECT ROUND(conf::DECIMAL/(conf+notconf),2) as rate
FROM (
SELECT DISTINCT COUNT(user_id) as users,
COUNT(CASE WHEN signup_action = 'Confirmed' THEN 1 END) as conf,
COUNT(CASE WHEN signup_action = 'Not Confirmed' THEN 1 END) as notconf
FROM emails e
LEFT JOIN texts t ON e.email_id = t.email_id
) t1;
