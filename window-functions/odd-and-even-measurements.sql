-- Odd and Even Measurements
-- Per day, sum measurements taken at odd vs even positions into separate
-- columns.
-- Concepts: aggregation, conditional-logic, ctes, date-and-string, subqueries, window-functions
-- Source: DataLemur (https://datalemur.com/questions/odd-even-measurements)

WITH cte AS (
SELECT measurement_time as times, measurement_value as values,
RANK () OVER(
PARTITION BY EXTRACT(DAY FROM measurement_time)
ORDER BY measurement_time)rn FROM measurements
GROUP BY times, values
ORDER BY times)

SELECT DATE(times) as dates, sum(CASE WHEN rn%2 != 0 THEN values END) as odd_sum,
sum(CASE WHEN rn%2 = 0 THEN values END) as even_sum
FROM cte
GROUP BY dates
ORDER by dates
