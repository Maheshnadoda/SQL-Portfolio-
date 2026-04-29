SELECT * FROM employee;


-- retrieve employee whose salary is between 40000 and 60000 -- use BETWEEN operators

SELECT first_name, department, salary
FROM employee
WHERE salary BETWEEN 40000 AND 60000;


-- find employee whose first_name start with "a" -- using LIKE operators
SELECT first_name, last_name, department
FROM employee
WHERE first_name LIKE 'A%';


-- retrieve the employee who belongs to either the 'IT' or 'Finance' department using IN operators
SELECT first_name, last_name, department
FROM employee
WHERE department IN ('Finance','IT');








