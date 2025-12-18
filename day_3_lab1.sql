/*
Salesman-Customer Representation
From the following tables write a SQL query to find the salesperson(s) and the 
customer(s) he represents. Return Customer Name, city, Salesman, commission.
*/ 
create database labsession_1;
use labsession_1;

create table salesman1(
salesman_id int primary key,
name varchar(255),
city varchar(255),
commission float
);

create table customer1(
customer_id int primary key,
cust_name varchar(255),
city varchar(255),
grade int,
salesman_id int,
foreign key(salesman_id) references salesman1(salesman_id)
);

INSERT INTO salesman1 (salesman_id, name, city, commission) VALUES
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', 0.13),
(5005, 'Pit Alex', 'London', 0.10),
(5006, 'Mc Lyon', 'Paris', 0.14),
(5007, 'Paul Adam', 'Rome', 0.13),
(5003, 'Lauson Hen', 'San Jose', 0.12);

INSERT INTO customer1 (customer_id, cust_name, city, grade, salesman_id) VALUES
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3007, 'Brad Davis', 'New York', 200, 5001),
(3005, 'Graham Zusi', 'California', 200, 5002),
(3008, 'Julian Green', 'London', 300, 5002),
(3004, 'Fabian Johnson', 'Paris', 300, 5006),
(3009, 'Geoff Cameron', 'Berlin', 100, 5003),
(3003, 'Jozy Altidor', 'Moscow', 200, 5007),
(3001, 'Brad Guzan', 'London', NULL, 5005);

SELECT c.cust_name as Customer_name, c.city as Customer_city, s.name as Salesman, s.commission
FROM customer1 c
Join salesman1 s
on c.salesman_id = s.salesman_id;
