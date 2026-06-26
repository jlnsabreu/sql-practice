-- Average Review Ratings
-- Average star rating per product per month, sorted by month then product.
-- Concepts: aggregation
-- Source: DataLemur (https://datalemur.com/questions/sql-avg-review-ratings)

SELECT DATE_PART('month',submit_date) as mth, product_id as product, ROUND(AVG(stars),2) as avg_stars FROM reviews
GROUP BY mth, product_id
ORDER BY mth, product_id;
