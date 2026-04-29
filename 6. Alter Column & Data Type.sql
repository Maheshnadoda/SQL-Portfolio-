-- Drop the table if it already exists
DROP TABLE IF EXISTS users;


-- Create the users table
CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    age INT,
    city VARCHAR(50)
);

SELECT * FROM users;


-- Insert 5 sample users into the users table
INSERT INTO users (username, email, age, city)
		VALUES ('john_smith', 'john.smith@email.com', 28, 'London'),
				('aisha_khan', 'aisha.khan@email.com', 26, 'Manchester'),
				('michael_brown', 'michael.brown@email.com', 35, 'Birmingham'),
				('sophie_williams', 'sophie.williams@email.com', 24, 'Leeds'),
				('daniel_garcia', 'daniel.garcia@email.com', 30, 'Liverpool');


-- Select specific values
SELECT user_id, username, age FROM users;


-- Update users' age using a username
UPDATE users
SET age = 25
WHERE username = 'john_smith'

-- Values show as ascending after the update
SELECT * FROM users ORDER BY user_id ASC;


-- Update users' city  using a user_id
UPDATE users
SET city='Edingburg'
WHERE Age ='25';

-- Multiple changes using the  
UPDATE users
SET age = '30', city= 'Reading'
WHERE user_id =1 ;

UPDATE users
SET email='john_smith@yahoo.com'
WHERE Age ='30';

--Update using the LIKE function
UPDATE users
SET age=age+1
WHERE email LIKE '%@yahoo.com'; 


-- To rename the username column to full_name

ALTER TABLE users
RENAME username TO full_name;

SELECT * FROM users ORDER BY user_id ASC;


-- TO change the type of the age column from INT to Smallint

ALTER TABLE users
ALTER COLUMN age TYPE SMALLINT;


-- To add a not null constraint to the city column

ALTER TABLE users
ALTER COLUMN city SET NOT NULL;


-- To add a check constraint to the age column

ALTER TABLE users
ADD CONSTRAINT age CHECK(age>=18);


-- Change table name from users to customers

ALTER TABLE users
RENAME TO customers;


SELECT * FROM customers ORDER BY user_id ASC;







