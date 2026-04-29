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

-- Get all category in uppercase

SELECT UPPER(category) AS category_capital
FROM products;

-- Get all category in lowercase

SELECT LOWER(category) AS category_capital
FROM products;

-- join product_name and category using the hypen

SELECT CONCAT(product_name,'_',category) AS Product_details
FROM products;

-- Extract the first 5 character from the product_name

SELECT SUBSTRING(product_name, 1,5) AS short_name
FROM products;

-- count lenght

SELECT product_name, LENGTH(product_name) AS COUNT_OF_CHAR
FROM products;

-- Trim the values

SELECT LENGTH(TRIM(product_name)) AS TRIM_TEXT
FROM products;


-- replace the word 'stand' to 'fashion'

SELECT REPLACE(category, 'Stand', 'Fashion') AS updated
FROM products;

-- GET First 3 character using left and get last 3 character using right


SELECT LEFT(product_name,3) AS First_3
FROM products;

SELECT RIGHT(product_name,3) AS First_3
FROM products;




