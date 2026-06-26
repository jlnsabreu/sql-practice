-- Tweets' Rolling Averages
-- 3-day rolling average of tweets per user, ordered by user and date.
-- Concepts: aggregation, date-and-string, window-functions
-- Source: DataLemur (https://datalemur.com/questions/rolling-average-tweets)

SELECT user_id,tweet_date,ROUND(AVG(tweet_count) OVER (
PARTITION BY user_id
ORDER BY tweet_date
RANGE BETWEEN INTERVAL '2 days' PRECEDING AND CURRENT ROW
),2) as roil_avg_3d FROM tweets
ORDER BY user_id, tweet_date
