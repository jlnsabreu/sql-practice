-- Average Post Hiatus (Part 1)
-- For users who posted at least twice in 2021, find the day gap between
-- their first and last post that year.
-- Concepts: aggregation, date-and-string
-- Source: DataLemur (https://datalemur.com/questions/sql-average-post-hiatus-1)

SELECT user_id, MAX(post_date::date) - MIN(post_date::date) as days_between FROM posts
WHERE post_date BETWEEN '2021-01-01' AND '2021-12-31'
GROUP BY user_id
HAVING count(user_id) >= 2;
