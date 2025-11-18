use productDB;
show databases;

CREATE TABLE customers (
    cus_id INT PRIMARY KEY,
    cus_name VARCHAR(100) NOT NULL,
    cus_email VARCHAR(150) UNIQUE
);

CREATE TABLE orders (
    ord_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(cus_id)
);


insert into customers(cus_id, cus_name, cus_email)values
(1, 'Rishika',  'rishika@gmail.com'),
(2, 'Dharshni',  'dharshni@gmail.com'),
(3, 'Priyanka',  'priya@gmail.com'),
(4, 'pandi',  'pands@gmail.com'),
(5, 'Abi',  'abitha@gmail.com');

select * from customers;

insert into orders (ord_id, order_date, amount, customer_id)values
(154, '2025-09-13', 150, 1),
(157, '2025-07-15', 500, 2),
(164, '2025-01-27', 250, 3),
(163, '2025-11-11', 520, 4),
(170, '2025-05-21', 1250,5);

select * from orders;

/* using the inner join */

SELECT 
    customers.cus_name,
    orders.ord_id,
    orders.order_date,
    orders.amount
FROM customers
INNER JOIN orders
    ON customers.cus_id = orders.customer_id;
    
/* using left join */   

SELECT 
    customers.cus_name,
    orders.ord_id,
    orders.order_date,
    orders.amount
FROM customers
left JOIN orders
    ON customers.cus_id = orders.customer_id; 
    