-- Second Day Confirmation
-- Find users who confirmed their account exactly one day after signing up.
-- Concepts: date-and-string, joins
-- Source: DataLemur (https://datalemur.com/questions/second-day-confirmation)

SELECT user_id FROM emails e
JOIN texts t ON e.email_id = t.email_id
WHERE action_date::DATE - signup_date::DATE = 1
AND signup_action = 'Confirmed';
