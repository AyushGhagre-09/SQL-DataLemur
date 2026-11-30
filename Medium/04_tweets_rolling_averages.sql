-- Problem  :  Tweets' Rolling Averages
-- Difficulty: Medium 
-- Link     : https://datalemur.com/questions/rolling-average-tweets

-- Your solution here
SELECT 
 user_id,
 tweet_date,
 ROUND(AVG(tweet_count)OVER(
     PARTITION BY user_id 
     ORDER BY user_id ASC 
     ROWS BETWEEN 2 PRECEDING  AND CURRENT ROW
     ),2) AS rolling_avg_3d
FROM tweets 
