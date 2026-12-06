-- Problem  :  Top Three Salaries
-- Difficulty: Medium 
-- Link     : https://datalemur.com/questions/sql-top-three-salaries

-- Your solution here
WITH top_three_salaries_dept_wise AS(
SELECT
 d.department_name,
 e.name,
 e.salary,
 DENSE_RANK() OVER(PARTITION BY d.department_id ORDER BY e.salary DESC) AS rnk
FROM employee as e 
INNER JOIN department as d 
 ON e.department_id=d.department_id
)

SELECT 
 department_name,
 name,
 salary
FROM top_three_salaries_dept_wise
WHERE rnk<=3
ORDER BY department_name ASC,salary DESC,name ASC
