-- Problem  :  Supercloud Customer
-- Difficulty: Medium 
-- Link     : https://datalemur.com/questions/supercloud-customer

-- Your solution here
  SELECT 
  c.customer_id
  FROM customer_contracts AS c 
  INNER JOIN products AS p 
  ON c.product_id=p.product_id
  GROUP BY c.customer_id
  HAVING COUNT(DISTINCT p.product_category)>=(
        SELECT COUNT(DISTINCT product_category)
        FROM products
 
  )
