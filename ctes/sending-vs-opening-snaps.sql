-- Sending vs. Opening Snaps
-- Per age bucket, the share of time spent sending vs opening snaps.
-- Concepts: aggregation, conditional-logic, ctes, joins, subqueries
-- Source: DataLemur (https://datalemur.com/questions/time-spent-snaps)

WITH sums AS (
SELECT SUM(CASE WHEN activity_type = 'send' THEN time_spent END) as send_sum,
SUM(CASE WHEN activity_type = 'open' THEN time_spent END) as open_sum,
age_bucket
FROM activities act
JOIN age_breakdown ages ON act.user_id = ages.user_id
GROUP BY age_bucket)

SELECT age_bucket, round(send_sum/(send_sum+open_sum)*100.0,2) as send_perc,
round(open_sum/(send_sum+open_sum)*100.0, 2) as open_perc
FROM sums
