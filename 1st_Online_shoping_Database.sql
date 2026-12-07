CREATE DATABASE ONLINE_SHOPPING;

USE ONLINE_SHOPPING;

DROP TABLE customer;

CREATE TABLE Customer (
	customer_ID INT PRIMARY KEY ,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) unique CHECK (email LIKE "%@gmail.com"),
    phone_number INT NOT NULL CHECK (phone_number REGEXP '[0-9]{10}$'), 
    address VARCHAR(100) NOT NULL DEFAULT 'INDIA',
    age INT
);

CREATE TABLE Product (
	product_ID INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0) 
);

CREATE TABLE Orders (
	order_ID INT NOT NULL, 
    customer_ID INT NOT NULL,
    product_ID INT NOT NULL,
    order_date DATE,
    quantity INT ,
    order_status ENUM('Pending', 'Shipped', 'Delivered', 'Cancelled'),
    FOREIGN KEY(product_ID) REFERENCES Product(product_ID),
    FOREIGN KEY(customer_ID) REFERENCES Customer(customer_ID)
);

SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;