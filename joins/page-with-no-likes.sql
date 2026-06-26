-- Page With No Likes
-- Return the IDs of pages with zero likes, in ascending order.
-- Concepts: joins
-- Source: DataLemur (https://datalemur.com/questions/sql-page-with-no-likes)

SELECT p.page_id FROM pages p
LEFT JOIN page_likes l ON p.page_id = l.page_id
WHERE liked_date IS NULL
ORDER BY page_id;
