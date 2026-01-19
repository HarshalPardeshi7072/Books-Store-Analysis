create database Online_BookStore ;
use Online_BookStore ;

create table Books(
Book_ID serial primary key not null,
Title varchar (100) not null,
Author varchar(50) not null,
Genre varchar(50) not null,
Published_Year int not null,
Price numeric (10,2) not null,
Stock int not null
) ;

Select * from Books ;

Create table Customer(
Customer_ID serial primary key not null,
Customer_Name varchar(100) not null,
Email varchar(50) not null,
Phone int not null,
City varchar(25) not null,
Country varchar (20) not null
) ;

Select * from Customer ;

create table Orders (
Order_ID int primary key not null,
Customer_ID int not null,
Book_ID int not null,
Order_Date date not null,
Quantity int not null,
Total_Amount numeric(10,2) not null
) ;

Select * from Orders ;
Select * from books ;
Select * from Customer ;


                  --  Basic Quetions 

-- 1)  Retrieve all books in the "Fiction" genre:
 select * from books
 where genre = 'Fiction' ;

-- 2) Find books published after the year 1950:
select * from books
where published_year > 1950 ;


-- 3) List all customers from the Canada:
select * from customer
where Country = 'Canada' ;

-- 4) Show orders placed in November 2023:
 select * from orders
 where Order_Date between '2023-11-01' and '2023-11-30' ; 

-- 5) Retrieve the total stock of books available:
 select sum(Stock) as total_stock from books ;

-- 6) Find the details of the most expensive book:
select * from books
 order by Price 
 desc limit 1 ;

-- 7) Show all customers who ordered more than 1 quantity of a book:
select * from orders
where Quantity > 1 ;

-- 8) Retrieve all orders where the total amount exceeds $20:
select * from orders
where Total_Amount > 20 ; 

-- 9) List all genres available in the Books table:
select distinct Genre,Stock from books ;
 
-- 10) Find the book with the 25 lowest stock:
select * from books order by Stock asc limit 25 ;

-- 11) Calculate the total revenue generated from all orders:
 select sum(Total_Amount) as Total_revenue from orders ;
 
 
                               -- Advance quetions
                               
 
 -- 1) Retrieve the total number of books sold for each genre:
SELECT 
    b.Genre, SUM(o.Quantity) AS Total_sold
FROM
    orders o
        JOIN
    books b ON o.Book_id = b.book_id
GROUP BY b.Genre;


-- 2) Find the average price of books in the "Fantasy" genre:
SELECT 
    AVG(price) AS average_price
FROM
    books
WHERE
    genre = 'Fantasy';


-- 3) List customers who have placed at least 2 orders:
SELECT 
    o.customer_id,
    c.customer_name,
    COUNT(o.quantity) AS order_count
FROM
    orders o
        JOIN
    customer c ON o.customer_id = c.customer_id
GROUP BY o.customer_id , c.customer_name
HAVING COUNT(o.quantity) > 2;


-- 4) Find the most frequently ordered book:
SELECT 
    o.book_id, b.title, COUNT(order_id) AS total_count
FROM
    orders o
        JOIN
    books b ON o.book_id = b.book_id
GROUP BY o.book_id , b.title
ORDER BY total_count DESC;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT 
    *
FROM
    books
WHERE
    genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:
SELECT 
    b.author, SUM(o.quantity) AS Total_book_sold
FROM
    orders o
        JOIN
    books b ON b.book_id = o.book_id
GROUP BY b.author;

-- 7) List the cities where customers who spent over $100 are located:
SELECT DISTINCT
    c.city, total_amount
FROM
    orders o
        JOIN
    customer c ON o.customer_id = c.customer_id
WHERE
    o.total_amount >= 100;
    

-- 8) Find the customer who spent the most on orders:
SELECT 
    c.customer_id,
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM
    orders o
        JOIN
    customer c ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.customer_name
ORDER BY total_spent DESC
LIMIT 5;


-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT 
    b.book_id,
    b.title,
    b.stock,
    COALESCE(SUM(o.quantity), 0) AS order_quantity,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_quantity
FROM
    books b
        LEFT JOIN
    orders o ON b.book_id = o.book_id
GROUP BY b.book_id
order by b.book_id;