-- Top Three Salaries
-- Employees whose salary ranks among the top 3 in their department.
-- Concepts: ctes, joins, subqueries, window-functions
-- Source: DataLemur (https://datalemur.com/questions/sql-top-three-salaries)

WITH salary_cte AS (
SELECT department_name, name, salary,
DENSE_RANK() OVER(PARTITION BY department_name
ORDER BY salary DESC) rn FROM employee e
JOIN department d ON e.department_id = d.department_id)

SELECT department_name, name, salary FROM salary_cte
WHERE rn IN (1,2,3)
ORDER BY department_name, salary desc, name
