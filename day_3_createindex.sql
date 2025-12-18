
use 1612wiprodb;

CREATE TABLE employees1 (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT,
    dept VARCHAR(30)
);
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'C:\wiprotestdata.csv'
INTO TABLE employees
FIELDS TERMINATED BY ',' 
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS;
select * from employees1;



use 1612wiprodb;
 
 
CREATE TABLE dbwiprodec (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    email VARCHAR(100),
    salary INT,
    dept VARCHAR(30)
);
 
INSERT INTO dbwiprodec VALUES
(101, 'Arun', 'arun@gmail.com', 50000, 'HR'),
(102, 'Bala', 'bala@gmail.com', 60000, 'IT'),
(103, 'Chitra', 'chitra@gmail.com', 55000, 'IT'),
(104, 'Divya', 'divya@gmail.com', 45000, 'HR'),
(105, 'Eshan', 'eshan@gmail.com', 70000, 'Finance');
 
 
create index idx_dept
on dbwiprodec(dept);
 
-- apply the index 
select * from dbwiprodec where dept='IT';
 
show index from dbwiprodec;
 
drop index idx_dept on dbwiprodec;