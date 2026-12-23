-- Problem  :  Odd and Even Measurements
-- Difficulty: Medium 
-- Link     : https://datalemur.com/questions/odd-even-measurements

-- Your solution here
WITH rank_measurement AS(
SELECT 
 DATE_TRUNC('day', measurement_time) AS  measurement_day,
 measurement_value,
 ROW_NUMBER()OVER(PARTITION BY DATE_TRUNC('day', measurement_time)  ORDER BY measurement_time ASC) AS rn
FROM measurements
)

SELECT 
 measurement_day,
 SUM(CASE WHEN rn%2!=0 THEN measurement_value END ) AS odd_sum,
 SUM(CASE WHEN rn%2=0 THEN measurement_value END ) AS even_sum
FROM rank_measurement  
GROUP BY measurement_day
