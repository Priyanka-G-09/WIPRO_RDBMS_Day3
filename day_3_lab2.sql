/*
Sales & City Matching
From the following tables write a SQL query to find the salesperson and customer 
who reside in the same city. Return Salesman, cust_name and city.
*/
create database labsession2;
use labsession2;

create  table salesman(
salesman_id int primary key,
name varchar(255),
city varchar(200),
commission float
);

create table customer(
customer_id int primary key,
cust_name varchar(255),
city varchar(255),
grade int,
salesman_id int,
foreign key (salesman_id) references salesman(salesman_id)
);

INSERT INTO salesman (salesman_id, name, city, commission) VALUES
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', 0.13),
(5005, 'Pit Alex', 'London', 0.10);


INSERT INTO customer (customer_id, cust_name, city, grade, salesman_id) VALUES
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3007, 'Brad Davis', 'New York', 200, 5001),
(3005, 'Graham Zusi', 'California', 200, 5002),
(3008, 'Julian Green', 'London', 300, 5002);

select * from customer;
select * from salesman;

SELECT s.name AS Salesman, c.cust_name AS Customer_Name, s.city
FROM salesman s
JOIN customer c 
ON s.city = c.city;
