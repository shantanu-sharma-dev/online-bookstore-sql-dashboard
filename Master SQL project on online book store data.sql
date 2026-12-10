CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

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

-- 1) Retrieve all books in the "Fiction" genre:
SELECT *
FROM Books
WHERE Genre = 'Fiction';

-- 2) Find books published after the year 1950:
SELECT *
FROM Books
WHERE Published_Year > 1950;

-- 3) List all customers from the Canada:
SELECT *
FROM Customers
WHERE Country = 'Canada';

-- 4) Show orders placed in November 2023:
SELECT *
FROM Orders
WHERE Order_Date >= '2023-11-01'
  AND Order_Date <  '2023-12-01';

-- 5) Retrieve the total stock of books available:
SELECT SUM(Stock) AS total_stock
FROM Books;

-- 6) Find the details of the most expensive book:
SELECT *
FROM Books
ORDER BY Price DESC
LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT DISTINCT c.Customer_ID, c.Name, c.Email
FROM Customers c
JOIN Orders o ON o.Customer_ID = c.Customer_ID
WHERE o.Quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT *
FROM Orders
WHERE Total_Amount > 20;

-- 9) List all genres available in the Books table:
SELECT DISTINCT Genre
FROM Books
ORDER BY Genre;

-- 10) Find the book with the lowest stock:
SELECT *
FROM Books
ORDER BY Stock ASC
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(Total_Amount) AS total_revenue
FROM Orders;

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
SELECT b.Genre, SUM(o.Quantity) AS books_sold
FROM Orders o
JOIN Books b ON b.Book_ID = o.Book_ID
GROUP BY b.Genre
ORDER BY books_sold DESC;

-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(Price) AS avg_price
FROM Books
WHERE Genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
SELECT c.Customer_ID, c.Name, COUNT(o.Order_ID) AS order_count
FROM Customers c
JOIN Orders o ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID, c.Name
HAVING COUNT(o.Order_ID) >= 2;

-- 4) Find the most frequently ordered book:
SELECT b.Book_ID, b.Title, COUNT(o.Order_ID) AS times_ordered
FROM Books b
JOIN Orders o ON o.Book_ID = b.Book_ID
GROUP BY b.Book_ID, b.Title
ORDER BY times_ordered DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT *
FROM Books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.Author, SUM(o.Quantity) AS total_sold
FROM Orders o
JOIN Books b ON b.Book_ID = o.Book_ID
GROUP BY b.Author
ORDER BY total_sold DESC;

-- 7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.City
FROM Customers c
JOIN Orders o ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID, c.City
HAVING SUM(o.Total_Amount) > 30
ORDER BY c.City;

-- 8) Find the customer who spent the most on orders:
SELECT c.Customer_ID, c.Name, SUM(o.Total_Amount) AS total_spent
FROM Customers c
JOIN Orders o ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY total_spent DESC
LIMIT 1;

--9) Calculate the stock remaining after fulfilling all orders:
SELECT b.Book_ID,
       b.Title,
       b.Stock AS original_stock,
       COALESCE(SUM(o.Quantity), 0) AS total_ordered,
       b.Stock - COALESCE(SUM(o.Quantity), 0) AS remaining_stock
FROM Books b
LEFT JOIN Orders o ON o.Book_ID = b.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock
ORDER BY b.Book_ID;




