SELECT * FROM employee;


-- Find a employee where emial column is null (if applicable)

SELECT first_name, department, salary, email
FROM employee
WHERE email IS NULL;


-- List employees sorted by salary in DESCENDING order
SELECT first_name, last_name, salary
FROM employee
ORDER BY salary DESC;


-- retrieve the top 5 highest paid employee
SELECT first_name, last_name, salary
FROM employee
ORDER BY salary
LIMIT 5;

-- other method
SELECT first_name, last_name, salary
FROM employee
ORDER BY salary ASC
LIMIT 5;


-- retrieve a list of unique departments
SELECT DISTINCT department
FROM employee; 


SELECT COUNT (DISTINCT department) AS DEP_UNIQUE_COUNT
FROM employee;








