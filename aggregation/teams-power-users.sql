-- Teams Power Users
-- Find the top 2 users by messages sent in August 2022, with their totals,
-- descending.
-- Concepts: aggregation
-- Source: DataLemur (https://datalemur.com/questions/teams-power-users)

SELECT sender_id, count(sender_id) as message_count FROM messages
WHERE sent_date BETWEEN '2022-08-01' AND '2022-08-31'
GROUP BY sender_id
ORDER BY message_count DESC
LIMIT 2;
