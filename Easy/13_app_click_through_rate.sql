-- Problem  :  App Click-through Rate (CTR)
-- Difficulty: Easy 
-- Link     : https://datalemur.com/questions/click-through-rate

-- Your solution here
SELECT 
app_id,
ROUND(COUNT(CASE WHEN event_type='click' THEN 1 END)*100.0/COUNT(CASE WHEN event_type='impression' THEN 1 END),2) AS ctr
FROM events
WHERE timestamp>='2022-01-01 00:00:00' AND timestamp<'2023-01-01 00:00:00'
GROUP BY app_id
