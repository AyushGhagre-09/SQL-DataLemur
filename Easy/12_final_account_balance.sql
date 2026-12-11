-- Problem  :  Final Account Balance
-- Difficulty: Easy 
-- Link     : https://datalemur.com/questions/final-account-balance

-- Your solution here
SELECT 
 account_id,
 SUM(CASE WHEN transaction_type='Deposit' THEN amount END )-SUM(CASE WHEN transaction_type='Withdrawal' THEN amount END ) AS final_balance
FROM transactions 
GROUP BY account_id
