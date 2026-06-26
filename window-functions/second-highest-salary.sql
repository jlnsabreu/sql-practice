-- Second Highest Salary
-- Find the second-highest salary in the table.
-- Concepts: subqueries, window-functions
-- Source: DataLemur (https://datalemur.com/questions/sql-second-highest-salary)

SELECT salary FROM (SELECT DISTINCT salary, row_number() OVER(
ORDER BY salary DESC) rn
FROM employee) sal
WHERE rn=2;
