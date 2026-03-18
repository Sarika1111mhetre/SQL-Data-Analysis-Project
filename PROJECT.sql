CREATE DATABASE project;

--Book
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
SELECT * FROM Books;

--Customer
CREATE TABLE Customer(
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR (100),
	Email VARCHAR (100),
	Phone VARCHAR (100),
	City VARCHAR (100),
	Country VARCHAR(100)
);
SELECT * FROM Customer;

ALTER TABLE customer
ALTER COLUMN country TYPE VARCHAR(150);

--Orders
CREATE TABLE Orders(
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customer(Customer_ID), -- used foreign key
	Book_ID INT REFERENCES Books(Book_ID), -- foreign key
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)
);
SELECT * FROM ORDERS;

SELECT * FROM Books;
SELECT * FROM Customer;
SELECT * FROM ORDERS;

--Q1. Retrieve all books in the 'Fiction' genre
SELECT * FROM Books
WHERE Genre='Fiction';

--Q2. Find books published after the year 1950

SELECT * FROM Books
WHERE Published_Year >1950;

SELECT Title, Published_Year
FROM Books
WHERE Published_Year >1950;

-- 3) List all customers from the Canada:

SELECT * FROM Customer
WHERE  country = 'Canada';

-- 4) Show orders placed in November 2023:
SELECT * FROM Orders
WHERE Order_date BETWEEN' 2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(Stock) AS Total_stock
FROM Books;

-- 6) Find the details of the most expensive book:
SELECT MAX(Price) AS Expesive_Book
FROM Books;

SELECT * FROM Books 
ORDER BY Price DESC;

SELECT * FROM Books
ORDER BY Price DESC LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE Quantity >1;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE Total_amount>20;

-- 9) List all genres available in the Books table:
SELECT DISTINCT genre FROM Books; -- DISTINCT is used to Remove duplicate data


-- 10) Find the book with the lowest stock:
SELECT * FROM Books ORDER BY Stock;


-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(Total_amount) AS Revenue 
FROM Orders;


--- Advance Questions------ 
-----x------x------x-------


-- 1) Retrieve the total number of books sold for each genre:
   SELECT * FROM ORDERS;

   SELECT b.genre, SUM(o.quantity) AS Total_Book_Sold
   FROM Orders o
   JOIN Books b
   ON o.book_id=b.book_id
   GROUP BY b.genre;
   
-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price) AS  Avg_price
FROM Books
WHERE Genre='Fantasy';

-- 3) List customers who have placed at least 2 orders:
SELECT o.customer_id, c.name, COUNT(o.order_id) AS Order_count
FROM Orders o
JOIN customer c ON  o.customer_id = c.customer_id
GROUP BY o.customer_id , c.name
HAVING COUNT(Order_id) >=2;


-- 4) Find the most frequently ordered book:
SELECT o.Book_id, b.title, COUNT(order_id) AS Order_Count
FROM Orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY o.Book_id , b.title
ORDER BY Order_Count DESC;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT * FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.author, SUM(o.Quantity) AS Total_Book_Sold_Author
FROM Orders o
JOIN Books b ON o.book_id = b.Book_id
GROUP BY b.author;

-- 7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.city, o.total_amount
FROM Orders o
JOIN customer c ON o.customer_id = c.customer_id
WHERE o.total_amount >30;

-- 8) Find the customer who spent the most on orders:
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_spend
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spend DESC;

--9) Calculate the stock remaining after fulfilling all orders:
SELECT b.stock, b.title, b.book_id, COALESCE(SUM(o.quantity),0) AS Order_quantity,
		b.stock -  COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id ORDER BY b. book_id;
