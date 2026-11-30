WITH ranked_dept_salaries AS (
    SELECT 
        name,
        salary,
        departmentId,
        DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS rnk
    FROM Employee
)
SELECT 
    d.name AS Department,
    r.name AS Employee,
    r.salary AS Salary
FROM ranked_dept_salaries r
JOIN Department d 
    ON r.departmentId = d.id
WHERE r.rnk = 1;
