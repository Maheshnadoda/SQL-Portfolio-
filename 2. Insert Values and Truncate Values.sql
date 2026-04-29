CREATE TABLE employee(
	employee_id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	Salary NUMERIC(10,2)
)

SELECT * FROM employee;

INSERT INTO employee(name, position, department, hire_date, salary)
		VALUES	('John Smith', 'Software Engineer', 'IT', '2021-06-15', 52000),
				('Aisha Khan', 'Data Analyst', 'Business Intelligence', '2020-03-22', 48000),
				('Michael Brown', 'Project Manager', 'Operations', '2019-11-05', 60000),
				('Sophie Williams', 'HR Officer', 'Human Resources', '2022-01-10', 42000),
				('Daniel Garcia', 'Network Engineer', 'IT', '2018-08-30', 55000);

TRUNCATE TABLE employee RESTART IDENTITY;