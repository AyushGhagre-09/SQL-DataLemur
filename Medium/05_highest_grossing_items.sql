-- Problem  :  Highest-Grossing Items
-- Difficulty: Medium 
-- Link     : https://datalemur.com/questions/sql-highest-grossing

-- Your solution here
WITH yearly_person_spend AS(
SELECT 
category,
product,
SUM(spend) AS total_spend,
RANK() OVER(PARTITION BY CATEGORY ORDER BY SUM(SPEND) DESC) AS rnk
FROM  product_spend
WHERE transaction_date >= "2022-01-01 00:00:00"  AND  transaction_date <"2023-01-01 00:00:00"
GROUP BY category,product
)
SELECT
 category,
 product,
 total_spend
FROM yearly_person_spend
WHERE rnk<=2



