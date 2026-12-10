# Online Bookstore SQL & Dashboard Project

An end-to-end data project on online bookstore data using **PostgreSQL**. It covers relational table design with foreign keys, 20 SQL queries from basic filters to joins and aggregations, and an interactive sales dashboard that presents the findings.

**Live dashboard:** [View the dashboard](https://shantanu-sharma-dev.github.io/online-bookstore-sql-dashboard/Bookstore_sales_dashboard.html)

---

## Project Overview

An online bookstore needs to know what sells, who buys, and what is running low on the shelf. This project answers those questions with SQL on three related tables and visualizes the results in a dashboard.

| Item | Details |
|---|---|
| Database | PostgreSQL |
| Tables | `Books`, `Customers`, `Orders` |
| Records | 500 books, 500 customers, 500 orders |
| Order period | 9 Dec 2022 to 7 Dec 2024 |
| Queries | 11 basic + 9 advanced |

---

## Database Schema

```
Customers (1) ────< Orders >──── (1) Books
```

| Table | Columns |
|---|---|
| **Books** | `Book_ID` (PK), `Title`, `Author`, `Genre`, `Published_Year`, `Price`, `Stock` |
| **Customers** | `Customer_ID` (PK), `Name`, `Email`, `Phone`, `City`, `Country` |
| **Orders** | `Order_ID` (PK), `Customer_ID` (FK), `Book_ID` (FK), `Order_Date`, `Quantity`, `Total_Amount` |

`Orders` links each purchase to one customer and one book through foreign keys.

---

## SQL Questions Covered

### Basic queries
1. Retrieve all books in the Fiction genre
2. Find books published after 1950
3. List all customers from Canada
4. Show orders placed in November 2023
5. Retrieve the total stock of books available
6. Find the details of the most expensive book
7. Show customers who ordered more than one copy of a book
8. Retrieve orders where the total amount exceeds $20
9. List all genres in the Books table
10. Find the book with the lowest stock
11. Calculate the total revenue from all orders

### Advanced queries
1. Total number of books sold for each genre
2. Average price of books in the Fantasy genre
3. Customers who have placed at least 2 orders
4. Most frequently ordered book
5. Top 3 most expensive Fantasy books
6. Total quantity of books sold by each author
7. Cities where customers who spent over $30 are located
8. Customer who spent the most on orders
9. Stock remaining after fulfilling all orders

**SQL concepts used:** `WHERE`, `ORDER BY`, `LIMIT`, `DISTINCT`, `GROUP BY`, `HAVING`, aggregate functions (`SUM`, `AVG`, `COUNT`), `INNER JOIN`, `LEFT JOIN` and `COALESCE`.

---

## Dashboard

The dashboard turns the order data into an interactive view with year and genre filters.

- **Summary row:** revenue, orders, books sold, customers and average order value
- **Revenue by month:** monthly sales trend
- **Revenue by genre:** which categories earn the most
- **Top countries:** the 8 highest-revenue countries
- **Best-selling titles:** ranked by revenue, with stock left and a low-stock flag (fewer than 10 copies)
- Supports light and dark mode

---

## Key Findings

| Metric | Value |
|---|---|
| Total revenue | $75,628.66 |
| Total orders | 500 |
| Books sold | 2,697 |
| Customers who ordered | 307 |
| Average order value | $151.26 |
| Genres | 7 |
| Titles with fewer than 10 copies in stock | 58 |

- **Romance** is the top genre by revenue ($13.1k), followed closely by **Mystery** ($12.8k) and **Science Fiction** ($11.8k).
- **Fiction** and **Biography** are the smallest genres, each under $8k.
- Revenue is spread across many countries, with no single country above about 2% of the total.
- December 2024 is a partial month because the data ends on 7 December.

---

## How to Run

1. Create a PostgreSQL database and open the SQL editor (pgAdmin or `psql`).
2. Run the `CREATE TABLE` statements in `online_bookstore_queries.sql`.
3. Import the CSV files into their tables, in this order: `Books`, `Customers`, `Orders`.
4. Run the queries one by one and compare the results with the dashboard.

---

## Tools Used

- PostgreSQL
- SQL
- MsExcel
- Power BI
