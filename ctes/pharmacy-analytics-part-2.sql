-- Pharmacy Analytics (Part 2)
-- Per manufacturer, count loss-making drugs and total absolute loss, largest
-- loss first.
-- Concepts: aggregation, ctes, subqueries
-- Source: DataLemur (https://datalemur.com/questions/non-profitable-drugs)

WITH a as (SELECT drug, cogs - total_sales as total_loss, manufacturer
FROM pharmacy_sales)
SELECT manufacturer, count(drug) as drug_count, SUM(total_loss) AS total_loss FROM a
WHERE total_loss > 0
GROUP BY manufacturer
ORDER BY total_loss DESC
