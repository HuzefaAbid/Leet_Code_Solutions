# Write your MySQL query statement below
WITH ranked_salaries AS (
    SELECT salary, DENSE_RANK () OVER(ORDER BY salary DESC) as rnk
    FROM employee
)
SELECT MAX(salary) as SecondHighestSalary
FROM ranked_salaries 
WHERE rnk = 2;