CREATE TABLE Employee3(
	employee_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	department_id INT 
);


INSERT INTO Employee3 (first_name, last_name, department_id)
VALUES
('Rahul', 'Sharma', 101),
('Priya', 'Mehta', 102),
('Ankit', 'Verma', 103),
('Simran', 'Kaur', NULL),
('Aman', 'Singh', 101);

SELECT * FROM Employee3;

CREATE TABLE Departments(
	department_id INT PRIMARY KEY,
	department_name VARCHAR(50) 
);

INSERT INTO Departments (department_id, department_name)
VALUES
(101, 'Sales'),
(102, 'Marketing'),
(103, 'IT'),
(104, 'HR');

SELECT * FROM Departments;

-- inner, left, right joins
SELECT e.employee_id, e.first_name, e.last_name,
		d.department_id, d.department_name
FROM Employee3 e
INNER JOIN
Departments d
ON e.department_id=d.department_id;

-- full Joins

SELECT e.employee_id, e.first_name, e.last_name,
		d.department_id, d.department_name
FROM Employee3 e
FULL OUTER JOIN
Departments d
ON e.department_id=d.department_id;

-- CROSS Joins

SELECT e.first_name, e.last_name, d.department_name
FROM Employee3 e
CROSS JOIN
Departments d;


-- SELF joins

SELECT e1.first_name AS Employee_name1,
		e2.first_name AS Employee_name2,
		d.department_name
FROM Employee3 e1 JOIN Employee3 e2
ON e1.department_id=e2.department_id AND e1.employee_id!=e2.employee_id
JOIN
departments d
ON 
e1.department_id=d.department_id;





