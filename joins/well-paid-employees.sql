-- Well Paid Employees
-- Identify employees who earn more than their direct manager.
-- Concepts: joins
-- Source: DataLemur (https://datalemur.com/questions/sql-well-paid-employees)

SELECT e1.employee_id,e1.name FROM employee e1
LEFT JOIN employee e2 ON e1.manager_id = e2.employee_id
WHERE e1.salary > e2.salary
