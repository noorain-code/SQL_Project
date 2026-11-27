create database bookstore;
use bookstore;
select * from Books;
select * from Customers;
select * from Orders;

--1. Retrieve all books in the "Fiction" genre.
SELECT * FROM Books
WHERE Genre='Fiction';

--2.Find the books published after the year 1950
SELECT * FROM Books
WHERE Published_Year>1950;

--3.List all customers from Canada
SELECT * FROM Customers
WHERE Country='Canada';

--4.Show orders placed in November 2023
SELECT * FROM Orders
WHERE Order_Date between '2023-11-01' and '2023-11-30';

--5.Retrieve the total stocks of books avalaible.
SELECT SUM(Stock)as Number_of_stocks  from Books;

--6.Find the details of most expensive book
SELECT TOP 1 * FROM Books Order by Price DESC ;

--7.Show all the customers who ordered more than 1 quantity of a book
SELECT * FROM Orders
WHERE Quantity>1;

--8.Retrieve all the orders where total amount exceeds $20.
SELECT * FROM Orders
WHERE Total_Amount>20;

--9.List all genre available in the books table
SELECT DISTINCT genre FROM Books;

--10.Find the book with the lowest stock
SELECT TOP 1 * FROM Books
ORDER BY Stock ASC;

--11.Calculate the total revenue generated from all orders
SELECT SUM(total_Amount) as REVENUE
FROM Orders;

--Advanced Queries
--1.Retrive the total number of books sold for each genre
SELECT b.Genre , SUM(o.Quantity) AS Quantity_sold
FROM Orders o
JOIN Books b ON o.Book_ID=b.Book_ID
GROUP BY b.Genre;

--2. Find the average price of books in the "Fantasy " genre
SELECT AVG(Price) as AVERAGE_PRICE
FROM Books
WHERE Genre ='Fantasy';

--3.List the customer who have placed at least 2 orders
SELECT customer_id,COUNT(order_id) as order_count
FROM orders
GROUP BY Customer_ID
HAVING COUNT(Order_ID) >=2;

--4.Find the most frequently ordered book
SELECT TOP 1 Book_ID,COUNT(Order_ID) AS Order_count
FROM Orders
GROUP BY Book_id
ORDER BY Order_count DESC;

--5.Show the top 3 most exepensive books of "Fantasy" genre
SELECT TOP 3 * FROM Books
WHERE Genre='Fantasy'
ORDER BY Price DESC;

--6.Retrive total quantity of books sold by each author
SELECT 
SUM(O.Quantity) AS TOTAL_QUANTITY_SOLD,B.Author
FROM Books B
join Orders O
ON B.Book_ID = O.Book_ID
GROUP BY B.Author,O.Quantity;

--7.List the cities where customer who spend over $30 are located
SELECT
DISTINCT c.City,o.Total_Amount
FROM Orders o
join Customers c
on o.Customer_ID=c.Customer_id
WHERE total_amount > 30;

--8.Find the customer who spent the most on orders
SELECT TOP 1 c.Customer_ID,c.Name,SUM(o.Total_Amount) AS TOTAL_SPENT
FROM Customers c
JOIN Orders o
on c.Customer_ID=o.Customer_ID
GROUP BY c.Customer_id,c.Name
ORDER BY TOTAL_SPENT DESC;

--9.Calculate the stock remaining after fulfilling all orders
SELECT b.Book_ID,b.Title,b.Stock,
COALESCE(SUM(o.Quantity),0) as Order_quantity,
b.Stock-COALESCE(SUM(o.Quantity),0) as Remaining_Quantity
FROM Books b
LEFT JOIN Orders o
ON b.Book_ID=o.Book_ID
GROUP BY b.Book_ID,b.Title,b.Stock;




