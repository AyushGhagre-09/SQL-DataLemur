-- Problem  :  Active User Retention
-- Difficulty: Hard
-- Link     : https://datalemur.com/questions/user-retention

-- Your solution here
WITH june_monthly_actions AS (
    SELECT 
        user_id,
        EXTRACT(MONTH FROM event_date) AS month,
        event_type
    FROM user_actions AS ua
    WHERE event_date >= '2022-06-01'
      AND event_date < '2022-07-01'
    GROUP BY user_id,MONTH
),
july_monthly_actions AS(
  SELECT 
        user_id,
        EXTRACT(MONTH FROM event_date) AS month,
        event_type
    FROM user_actions AS ua
    WHERE event_date >= '2022-07-01'
      AND event_date < '2022-08-01'
)

SELECT 
  jl.month,
  COUNT(CASE WHEN  jl.event_type IN ('sign-in','like','comment') AND ju.event_type IN ('sign-in','like','comment') THEN jl.user_id END) AS monthly_active_users 
FROM june_monthly_actions  AS ju
INNER JOIN july_monthly_actions AS jl
 ON ju.user_id=jl.user_id
GROUP BY jl.month
