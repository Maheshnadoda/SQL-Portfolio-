DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10, 2),
    quantity INT,
    added_date DATE,
    discount_rate NUMERIC(5, 2)
);

INSERT INTO products (product_name, category, price, quantity, added_date, discount_rate) VALUES
('Wireless Mouse', 'Electronics', 25.99, 50, '2026-01-10', 5.00),
('Bluetooth Speaker', 'Electronics', 45.50, 30, '2026-01-12', 10.00),
('Office Chair', 'Furniture', 120.00, 15, '2026-01-15', 7.50),
('Notebook Pack', 'Stationery', 12.75, 100, '2026-01-18', 0.00),
('Running Shoes', 'Sports', 75.00, 20, '2026-01-20', 12.00),
('Water Bottle', 'Accessories', 9.99, 80, '2026-01-22', 3.00),
('Desk Lamp', 'Electronics', 30.25, 40, '2026-01-25', 6.50),
('Backpack', 'Fashion', 55.00, 25, '2026-01-28', 8.00),
('Smartphone Stand', 'Accessories', 14.49, 60, '2026-02-01', 4.00),
('Gaming Keyboard', 'Electronics', 85.99, 18, '2026-02-03', 9.50);

SELECT * FROM products;


-- Get current date and time

SELECT NOW() AS Current_datetime;


-- Get current date

SELECT CURRENT_DATE AS Currunt_date;

SELECT added_date, CURRENT_DATE, (CURRENT_DATE - added_date) AS days_differnce
From products;

-- Get current time

SELECT CURRENT_TIME AS Currunt_Time;

-- Extract part of date

SELECT product_name, 
	EXTRACT(YEAR FROM added_date) AS added_year,
	EXTRACT(MONTH FROM added_date) AS added_month,
	EXTRACT(DAY FROM added_date) AS added_day
FROM products;


-- calculate age between dates

SELECT product_name, 
	AGE(CURRENT_DATE, added_date) AS age_since_date
FROM products;


-- Formate date as string

SELECT product_name, 
	TO_CHAR(added_date, 'DD-Mon-YYYY') AS Formate_date
FROM products;






