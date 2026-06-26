-- Patient Support Analysis (Part 1)
-- Count policy holders who made three or more calls.
-- Concepts: aggregation, ctes, subqueries
-- Source: DataLemur (https://datalemur.com/questions/frequent-callers)

WITH calls as (SELECT policy_holder_id, COUNT(case_id) as n_calls FROM callers
GROUP BY policy_holder_id)
SELECT count(policy_holder_id) as policy_holder_count FROM calls
WHERE n_calls >= 3
