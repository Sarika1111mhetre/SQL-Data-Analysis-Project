📊 SQL Data Analysis Project

📌 Project Overview

This project focuses on analyzing book sales, customer behavior, and order data using SQL.
It demonstrates how raw data can be transformed into meaningful insights for business decision-making.

🗂️ Dataset

The project uses three datasets:

- "Books.csv" – Contains book details (genre, price, stock)
- "Customers.csv" – Customer information
- "Orders.csv" – Order transactions

🎯 Business Objectives

- Analyze book sales performance
- Identify top customers and revenue contributors
- Understand purchasing patterns
- Monitor stock and inventory

🛠️ Tools & Technologies

- SQL (Joins, Aggregations, Subqueries)
- PostgreSQL 
- Microsoft Excel

🧠 SQL Concepts Used

- SELECT, WHERE, ORDER BY
- GROUP BY, HAVING
- INNER JOIN
- Subqueries
- Aggregate Functions (SUM, AVG, COUNT)

📁 Project Structure

- "Books.csv"
- "Customers.csv"
- "Orders.csv"
- "queries.sql" – Contains all SQL queries
- "README.md"

📌 Sample Queries

-- Retrieve all books in Fiction genre
SELECT * FROM books WHERE genre = 'Fiction';

-- Find top 5 customers by total spending
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- Calculate total revenue
SELECT SUM(total_amount) AS total_revenue
FROM orders;


📊 Key Insights

- Top customers contribute significantly to total revenue
- Fiction genre shows higher sales
- Some books have high demand but low stock
- Repeat customers place more orders

🚀 Future Improvements

- Add Power BI dashboard
- Use larger datasets
- Perform advanced analytics


👩‍💻 Author

Sarika Mhetre
Aspiring Data Analyst
LinkedIn:https://www.linkedin.com/in/sarika-mhetre-570b65251/

