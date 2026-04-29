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

-- Total quantity available from the products.

SELECT SUM(quantity) AS Total_Quantity
FROM products;

SELECT SUM(quantity) AS Total_Quantity
FROM products
WHERE category='Electronics' AND price > 30;

-- total number of product

SELECT COUNT(product_name) AS Total_Products
FROM products;

SELECT COUNT(*) AS Total_Products
FROM products;

-- count with condition

SELECT COUNT(*) AS Total_Products
FROM products
WHERE product_name LIKE '%Backpack%';


-- Average price of product

SELECT AVG(price) AS average_price
FROM products;


-- Average price of product with condition
SELECT AVG(price) AS average_price
FROM products
WHERE category='Electronics' OR added_date > '2026-01-10';


--- maximum and minimum price

SELECT MAX(price) AS MAX_PRICE,
	   MIN(price) AS MIN_PRICE
FROM products;





