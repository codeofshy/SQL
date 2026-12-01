-- to create a database
CREATE DATABASE testdb1;

-- to delete database
DROP DATABASE IF EXISTS test_db;


-- create table
CREATE TABLE customer 
(
CustID int8  PRIMARY KEY,
CustName varchar(50) NOT NULL,
Age  int  NOT NULL,
City  char(50),
Salary  numeric
);

-- SQL is case insesnsitive
SELECT * FROM CUSTOMER;
select cusTID from customer;

-- create table
CREATE TABLE school
(
id int GENERATED ALWAYS AS IDENTITY primary key,
name char(50),
location char(50)
);

-- insert values
INSERT INTO school (name, location)
VALUES 
('ABC', 'Mumbai'),
('BBB', 'Thane'),
('CCC', 'Pune');

-- fetch data
SELECT * FROM SCHOOL;

-- update data in table
UPDATE school
SET name = 'AAA'
WHERE id=1


-- DELETE
delete from school
where id = 3;

-- add column to your table
ALTER TABLE school
ADD COLUMN aided BOOL DEFAULT True;

-- delete column
ALTER TABLE school
DROP COLUMN aided;

-- MODIFY DATA TYPE OF COLUMN
ALTER TABLE school
ALTER COLUMN name TYPE CHAR(5);

-- truncate
TRUNCATE TABLE school;

-- drop
DROP TABLE school;















-- SELECT & WHERE CLAUSE
CREATE TABLE classroom
(
rollno int8  PRIMARY KEY,
name  varchar(50) NOT NULL,
house char(12) NOT NULL,
grade  char(1)
);

-- I'M NOT ABLE TO CREATE THIS AS IT classroom IS ALREADY CREATED AND sql IS CASE INSENSITIVE
CREATE TABLE CLASSroom
(
rollno int8  PRIMARY KEY,
name  varchar(50) NOT NULL,
house char(12) NOT NULL,
grade  char(1)
);


INSERT INTO classroom
(rollno, name, house, grade)
VALUES
(1, 'Sam', 'Akash', 'B'),
(2, 'Ram', 'Ram', 'A'),
(3, 'Shyam', 'Shyam', 'B'),
(4, 'Sundar', 'Agni', 'A'),
(5, 'Agni', 'Agni', 'B');

-- SELECT
-- BOTH SELECT GIVES SAME RESULT AS SQL IS CASE INSENSITIVE
SELECT * FROM classroom;
SELECT * FROM CLASSROOM;

SELECT name FROM classroom;

-- DISTINCT 
SELECT DISTINCT grade FROM classroom;

-- WHERE CLAUSE
SELECT name FROM classroom
WHERE GRADE='A';

-- LOGICAL
SELECT name FROM classroom
WHERE grade='A' AND rollno > 3;

-- LIMIT
SELECT * FROM classroom
LIMIT 3;

-- ORDER BY
-- DEFAULT GIVES ASC (ASCENDING)
SELECT * FROM classroom
ORDER BY name;

SELECT * FROM classroom
ORDER BY ROLLNO;

SELECT * FROM classroom
ORDER BY rollno DESC;

-- creating table using CSV data

-- step 1 : create table with the respective column and data type
CREATE TABLE customer
(
customer_id int8 primary key,
first_name varchar(50),
last_name varchar(50),
email varchar(100),
address_id int8
);

select * from customer;
-- DROP TABLE customer;

-- step 2 : copy csv data by location, delimiter,csv header
COPY customer (customer_id, first_name, last_name, email, address_id)
FROM 'C:\Users\shaya\Desktop\s_desk\Work\SQL by Rishabh\customer.csv'
DELIMITER ','
CSV HEADER;

-- creating table to load the data using csv
CREATE TABLE payment
(
customer_id INT8 PRIMARY KEY,
amount INT8 NOT NULL,
mode char(50),
payment_date date
);

SELECT * FROM payment;

COPY payment (customer_id, amount, mode, payment_date)
FROM 'C:\Users\shaya\Desktop\s_desk\Work\SQL by Rishabh\payment.csv'
DELIMITER ','
CSV HEADER;


-- STRING FUNCTION
/*
• UPPER() converts the value of a field to uppercase
• LOWER() converts the value of a field to lowercase
• LENGTH() returns the length of the value in a text field
• SUBSTRING() extracts a substring from a string
• NOW() returns the current system date and time
• FORMAT() used to set the format of a field
• CONCAT() adds two or more strings together
• REPLACE() Replaces all occurrences of a substring within a string, with a new substring
• TRIM() removes leading and trailing spaces (or other specified characters) from a string
*/
SELECT name, UPPER(name), LENGTH(name)
FROM classroom;

SELECT NOW()

-- AGGREGATE FUNCTION
/*
• COUNT() returns number of values 
• SUM() returns sum of all values
• AVG() returns average value
• MAX() returns maximum value
• MIN() returns minimum value
• ROUND() Rounds a number to a specified number of decimal places
*/

SELECT * FROM payment;

-- gives total count, instead of * we can also give specific column, will get the same result
SELECT COUNT(*) FROM payment;

-- getting count by column name
SELECT COUNT(mode) from payment;

-- get cound of disctinct mode
SELECT COUNT(DISTINCT mode) FROM payment;

SELECT SUM(amount) total_amount FROM payment;
SELECT MIN(amount) min_amount FROM payment;
SELECT MAX(amount) max_amount FROM payment;
SELECT round(AVG(amount), 2) avg_amount FROM payment;

-- Aggregate with Where clause
select * from payment
where mode='Cash';

select sum(amount) total_cash 
from payment
where mode='Cash';

-- GROUP BY clause
SELECT mode, sum(amount) Total
FROM payment
GROUP BY mode
ORDER BY Total DESC;

-- HAVING clause
-- this is used to filter the group by clause.

SELECT mode, COUNT(mode) AS Mode_count
FROM payment
GROUP BY mode
HAVING COUNT(mode) >= 3
ORDER BY Mode_count DESC;

SELECT mode, COUNT(mode) AS Mode_count
FROM payment
GROUP BY mode
HAVING COUNT(mode) >= 2 AND COUNT(mode) < 4
ORDER BY Mode_count DESC;

-- ORDER OF EXECUTION
-- FROM > WHERE > GROUP BY > HAVING > SELECT > ORDER BY

-- ATE AND TIME
SHOW TIMEZONE  -- Asia/Calcutta

SELECT NOW()  -- 2026-12-01 20:16:38.662434+05:30

SELECT TIMEOFDAY()  -- Tue Dec 01 20:19:09.590549 2026 IST

SELECT CURRENT_TIME  -- 20:19:44.559025+05:30
 
SELECT CURRENT_DATE  -- 2026-12-01

-- EXTRACT FUNCTION
SELECT NOW()  -- 2026-12-01 20:16:38.662434+05:30
SELECT EXTRACT(YEAR FROM NOW())
SELECT EXTRACT(QUArTER FROM NOW())
SELECT EXTRACT(MONTH FROM NOW())
SELECT EXTRACT(WEEK FROM NOW())
SELECT EXTRACT(DAY FROM NOW())
SELECT EXTRACT(HOUR FROM NOW())
SELECT EXTRACT(MINUTE FROM NOW())
SELECT EXTRACT(DOW FROM NOW())  -- DAY OF WEEK (0: SUNDAY, 1 MON,....6: SAT)
SELECT EXTRACT(DOY FROM NOW())  -- DAY OF YEAR
