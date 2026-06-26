-- App Click-through Rate (CTR)
-- Compute the 2022 click-through rate (clicks / impressions) per app,
-- rounded to 2 decimals.
-- Concepts: aggregation, joins, subqueries
-- Source: DataLemur (https://datalemur.com/questions/click-through-rate)

SELECT cl.app_id, round(100.0*count(cl.event_type)/imp.imp,2) as ctr FROM events cl
JOIN (
SELECT imp.app_id, count(imp.event_type) as imp FROM events imp
WHERE "timestamp" BETWEEN '2022-01-01' AND '2022-12-31'
AND event_type LIKE 'impression'
GROUP BY imp.app_id) as imp ON cl.app_id = imp.app_id

WHERE "timestamp" BETWEEN '2022-01-01' AND '2022-12-31'
AND event_type LIKE 'click'
GROUP BY cl.app_id, imp.imp
