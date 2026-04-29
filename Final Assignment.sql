-- Create Database
CREATE DATABASE OnlineBookStore;

-- Switch to the Database
\c OnlineBookStore;

-- Create Table
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS customers;

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--1. Retrieve all books in the "Fiction" Genre.
SELECT * FROM Books
WHERE Genre='Fiction';

--2. Find books published after the year 1950.
SELECT * FROM Books
WHERE published_year>1950;

--3. List all customers from Canada
SELECT * FROM Customers
WHERE country='Canada';

--4. Show order placed in Novermber 2023
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5. Retrieve the total stock of books available
SELECT SUM(stock) AS Total_stock
FROM Books;

--6. Find the details of the most expensive books
SELECT * FROM Books ORDER BY Price DESC LIMIT 1;

--7. show all the custmers who orderd more then 1 quantity
SELECT * FROM Orders
WHERE Quantity>1;

--8. Retrieve all orders where the total amount exceeds $20.
SELECT * FROM Orders
WHERE total_amount>20;

--9. List all genres available in the books table
SELECT DISTINCT genre FROM Books;

--10. Find the book with lowest stock
SELECT * FROM Books ORDER BY stock DESC LIMIT 1;

--11. Calculate the total revenue generated From all orders
SELECT SUM(total_amount) AS Revenue
FROM Orders;

------ ADVANCE QUESTION --------

-- 1. Retrieve the total number of book sold for each genre:
SELECT b.Genre, SUM(o.Quantity) AS Total_sold_Books
FROM Orders o
JOIN Books b
ON o.book_id = b.book_id
GROUP BY b.Genre;

--2. Find the average price of books in the "Fantasy" Genre,
SELECT AVG(price) AS Average_price
FROM Books
WHERE Genre = 'Fantasy';

--3. List a custmoser who have place atleast 2 orders.
SELECT o.customer_id, c.name, COUNT(o.order_id) AS ORDER_COUNT
FROM Orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(order_id) >=2;

--4. Find the most frequenty ordered Books.
SELECT o.book_id, b.title, COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;

--5. show the top 3 most expensive books of 'Fantasy' Genre.
SELECT * FROM Books
WHERE Genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;

--6. retrieve the total quantity of books sold by each author.
SELECT b.author, SUM(o.quantity) AS Total_books_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.author;

--7. List a cities where customers who spent over $30 are located.
SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount >=30;

--8. Find a customer who spent more in orders.
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_spend
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spend DESC LIMIT 1;

--9. Calculate the stock after the fullfiling all orders.
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_Quantity,
		b.stock - COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM Books b
INNER JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id;