-- Compressed Mean
-- Mean items per order from a compressed (count, occurrences)
-- representation, rounded to 1 decimal.
-- Concepts: aggregation
-- Source: DataLemur (https://datalemur.com/questions/alibaba-compressed-mean)

SELECT round((sum(order_occurrences*item_count)/sum(order_occurrences))::numeric,1) as mean FROM items_per_order;
