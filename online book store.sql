-- Create Database
CREATE DATABASE OnlineBookstore;
use OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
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
DROP TABLE IF EXISTS orders;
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
select * from books
Where Genre ='Fiction';


-- 2) Find books published after the year 1950:
select * from books
where Published_Year >1958;

-- 3) List all customers from the Canada:
select * from customers
where Country = 'canada';

-- 4) Show orders placed in November 2023:
select * from Orders
where Order_Date between '2023-11-01'and '2023-11-30';

-- 5) Retrieve the total stock of books available:
select sum(Stock) as total_stock
from books;

-- 6) Find the details of the most expensive book:
select * from books 
order by price desc
 limit 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
select * from orders
where quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:
select * from orders
where Total_Amount>20;

-- 9) List all genres available in the Books table:

select distinct genre from books;

-- 10) Find the book with the lowest stock:
select * from books 
order by stock asc;

-- 11) Calculate the total revenue generated from all orders:
select sum(total_amount) as revenue from orders;

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
SELECT 
    genre,
    SUM(sold_quantity) AS total_books_sold
FROM books
GROUP BY genre; 



-- 2) Find the average price of books in the "Fantasy" genre:
select avg(price) AS avg_fantasy_price
from books
where genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
select customer_id, COUNT(order_id) AS total_orders
from orders
group by customer_id
having COUNT(order_id) >= 2;

-- 4) Find the most frequently ordered book:
select * from orders;
SELECT book_id, SUM(quantity) AS total_ordered
FROM orders
GROUP BY book_id
ORDER BY total_ordered DESC
LIMIT 5;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select * from books
where genre='Fantasy'
order by price desc limit 3;


-- 6) Retrieve the total quantity of books sold by each author:
select b.author , sum(o.quantity) as total_books_sold
from orders o
join books b on o.book_id=b.book_id
group by b.Author;

-- 7) List the cities where customers who spent over $30 are located:
select distinct city
from orders o
join customers c on o.customer_id=c.customer_id
where o.total_amount>30;


-- 8) Find the customer who spent the most on orders:
select c.customer_id, c.name, sum(o.total_amount) as total_spent
from orders o
join customers c on o.Customer_id=c.Customer_id
group by c.customer_id , c.name
order by total_spent desc;


-- 9) Calculate the stock remaining after fulfilling all orders:
select b.book_id , b.title , b.stock , coalesce(sum(quantity),0) as order_quantity
from books b
left join orders o on b.book_id = o.book_id
group by b.Book_id;






