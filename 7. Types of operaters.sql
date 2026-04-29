DROP TABLE IF EXISTS employee;

CREATE TABLE employee(
	first_name VARCHAR(20) NOT NULL,
	last_name VARCHAR(20) NOT NULL,
	email VARCHAR(50) NOT NULL,
	department VARCHAR(50) NOT NULL,
	salary NUMERIC(10,2),
	joining_date DATE,
	age INT
)

SELECT * FROM employee;

INSERT INTO employee(first_name, last_name, email, department, salary, joining_date, age)
			VALUES ('John', 'Smith', 'john.smith@email.com', 'IT', 55000, '2022-03-15', 28),
					('Emma', 'Johnson', 'emma.johnson@email.com', 'HR', 48000, '2021-07-22', 32),
					('Liam', 'Brown', 'liam.brown@email.com', 'Finance', 62000, '2020-11-10', 35),
					('Olivia', 'Davis', 'olivia.davis@email.com', 'Marketing', 51000, '2023-01-05', 27),
					('Noah', 'Wilson', 'noah.wilson@email.com', 'Sales', 47000, '2021-09-18', 30),
					('Ava', 'Taylor', 'ava.taylor@email.com', 'IT', 59000, '2019-06-30', 34),
					('William', 'Anderson', 'william.anderson@email.com', 'Operations', 53000, '2022-12-12', 29),
					('Sophia', 'Thomas', 'sophia.thomas@email.com', 'Finance', 61000, '2020-04-25', 36),
					('James', 'Moore', 'james.moore@email.com', 'HR', 45000, '2023-05-14', 26),
					('Isabella', 'Martin', 'isabella.martin@email.com', 'Marketing', 50000, '2021-08-09', 31);


-- Calculate 10% on salary 
SELECT first_name, salary, (salary*0.10) AS Bounce FROM employee;

-- Calculate annual salary increment by 5% and show the monthly new salary as well 

SELECT first_name, last_name, salary,
		(salary * 12) AS annual_salary,
		(salary * 0.05) AS increment_salary,
		(salary + salary*0.05) AS new_salary,
		(salary * 1.05) AS new_salary2
FROM employee;

-- match salary
SELECT * FROM employee
WHERE salary=51000;

-- match all except HR

SELECT * FROM employee
WHERE department!= 'HR';


-- using AND operators

SELECT * FROM employee
WHERE age >= 30 AND salary>= 60000;


-- using OR operators

SELECT * FROM employee
WHERE age >= 30 OR salary>= 60000;

-- using NOT Operators

SELECT * FROM employee
WHERE age >= 30 AND salary>= 60000;


