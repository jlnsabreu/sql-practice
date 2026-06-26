-- Histogram of Tweets
-- Bucket users by how many tweets they posted in 2022, then count how many
-- users fall into each bucket.
-- Concepts: aggregation, ctes, subqueries
-- Source: DataLemur (https://datalemur.com/questions/sql-histogram-tweets)

WITH t1 as (SELECT COUNT(tweet_id) as t_count, user_id FROM tweets
WHERE tweet_date > '2021-12-31' AND tweet_date < '2023-01-01'
GROUP BY user_id)
SELECT count(user_id) AS users_num, t_count AS tweet_bucket FROM t1
GROUP BY tweet_bucket
