-- Cards issued Difference
-- For each card, the gap between its highest and lowest monthly issuance,
-- largest gap first.
-- Concepts: aggregation
-- Source: DataLemur (https://datalemur.com/questions/cards-issued-difference)

SELECT card_name,(MAX(issued_amount)-MIN(issued_amount)) as difference FROM monthly_cards_issued
GROUP BY card_name
ORDER BY difference DESC;
