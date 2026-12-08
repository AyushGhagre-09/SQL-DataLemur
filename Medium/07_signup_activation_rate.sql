-- Problem  :  Signup Activation Rate
-- Difficulty: Medium 
-- Link     : https://datalemur.com/questions/signup-confirmation-rate

-- Your solution here
SELECT
 ROUND(COUNT(CASE WHEN t.signup_action='Confirmed' THEN 1 END)*1.0/COUNT(*),2) AS confirm_rate
FROM  emails AS e 
INNER JOIN texts AS t 
 ON e.email_id=t.email_id;
