CREATE TABLE employee2(
	employee_id INT PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	Salary NUMERIC(10,2)
)

SELECT * FROM employee2; 


INSERT INTO employee2 (employee_id, name, position, department, hire_date, salary)
		VALUES ('101', 'John Smith', 'Software Engineer', 'IT', '2021-06-15', 52000),
				('102', 'Aisha Khan', 'Data Analyst', 'Business Intelligence', '2020-03-22', 48000),
				('103', 'Michael Brown', 'Project Manager', 'Operations', '2019-11-05', 60000),
				('104', 'Sophie Williams', 'HR Officer', 'Human Resources', '2022-01-10', 42000),
				('105', 'Daniel Garcia', 'Network Engineer', 'IT', '2018-08-30', 55000);

DELETE FROM employee2
WHERE employee_id = 105;


ALTER TABLE employee2
DROP COLUMN salary;


DROP TABLE IF EXISTS employee2;


DROP DATABASE IF EXISTS company;