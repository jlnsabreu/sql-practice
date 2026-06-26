-- Pharmacy Analytics (Part 1)
-- Top 3 most profitable drugs (sales minus cogs), highest profit first.
-- Concepts: basics
-- Source: DataLemur (https://datalemur.com/questions/top-profitable-drugs)

SELECT drug, total_sales-cogs as total_profit FROM pharmacy_sales
ORDER BY total_profit DESC
LIMIT 3;
