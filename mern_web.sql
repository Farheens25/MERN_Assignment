--Q1. Create a database named mern_web_db and select it for further operations.
--Create the following two tables:

CREATE DATABASE mern_web_db;
--Query OK, 1 row affected (0.03 sec)

use mern_web_db;
--Database changed

CREATE TABLE departments(
  department_id INT PRIMARY KEY AUTO_INCREMENT,
  department_name VARCHAR(50) UNIQUE NOT NULL,
  location VARCHAR(50) NOT NULL
);
--Query OK, 0 rows affected (0.09 sec)

CREATE TABLE users(
  id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  phone VARCHAR(15) UNIQUE,
  city VARCHAR(50) NOT NULL,
  role ENUM('Admin','STAFF') DEFAULT 'STAFF',
  is_active BOOLEAN DEFAULT TRUE,
  department_id INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
--Query OK, 0 rows affected (0.09 sec)

--Q2. Insert the following records into both tables using multiple-row INSERT statements

--Departments Table
INSERT INTO departments(department_id,department_name,location)
VALUES
(1,'IT','Pune'),
(2,'HR','Mumbai'),
(3,'Finance','Nashik'),
(4,'Marketing','Nagpur'),
(5,'Sales','Kolhapur');
--Query OK, 5 rows affected (0.02 sec)
--Records: 5  Duplicates: 0  Warnings: 0

--Users Table
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id)
VALUES
('Rahul','Patil','rahul@example.com','9000000001','Pune','Admin',1),
('Priya','Sharma','priya@example.com','9000000002','Mumbai','STAFF',2),
('Amit','Deshmukh','amit@example.com','9000000003','Pune','STAFF',1),
('Sneha','Joshi','sneha@example.com','9000000004','Nashik','STAFF',3),
('Rohan','Shinde','rohan@example.com','9000000005','Mumbai','Admin',2),
('Neha','Pawar','neha@example.com','9000000006','Pune','STAFF',1),
('Akash','Kadam','akas@example.com','9000000007','Nagpur','STAFF',4),
('Pooja','Jadhav','pooja@example.com','9000000008','Kolhapur','STAFF',5),
('Aditya','More','aditya@example.com','9000000009','Pune','STAFF',1),
('Sakshi','Kulkarni','sakshi@example.com','9000000010','Mumbai','ADMIN',2);
--Query OK, 10 rows affected (0.03 sec)
--Records: 10  Duplicates: 0  Warnings: 0

--Q3. Display all records from both the users and departments tables.

Select * from users;
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--| id | first_name | last_name | email              | phone      | city     | role  | is_active | department_id | created_at          |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--|  1 | Rahul      | Patil     | rahul@example.com  | 9000000001 | Pune     | Admin |         1 |             1 | 2026-12-16 12:16:14 |
--|  2 | Priya      | Sharma    | priya@example.com  | 9000000002 | Mumbai   | STAFF |         1 |             2 | 2026-12-16 12:16:14 |
--|  3 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  4 | Sneha      | Joshi     | sneha@example.com  | 9000000004 | Nashik   | STAFF |         1 |             3 | 2026-12-16 12:16:14 |
--|  5 | Rohan      | Shinde    | rohan@example.com  | 9000000005 | Mumbai   | Admin |         1 |             2 | 2026-12-16 12:16:14 |
--|  6 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  7 | Akash      | Kadam     | akas@example.com   | 9000000007 | Nagpur   | STAFF |         1 |             4 | 2026-12-16 12:16:14 |
--|  8 | Pooja      | Jadhav    | pooja@example.com  | 9000000008 | Kolhapur | STAFF |         1 |             5 | 2026-12-16 12:16:14 |
--|  9 | Aditya     | More      | aditya@example.com | 9000000009 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--| 10 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai   | Admin |         1 |             2 | 2026-12-16 12:16:14 |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--10 rows in set (0.00 sec)

Select* from departments;
--+---------------+-----------------+----------+
--| department_id | department_name | location |
--+---------------+-----------------+----------+
--|             1 | IT              | Pune     |
--|             2 | HR              | Mumbai   |
--|             3 | Finance         | Nashik   |
--|             4 | Marketing       | Nagpur   |
--|             5 | Sales           | Kolhapur |
--+---------------+-----------------+----------+
--5 rows in set (0.00 sec)

--Q4. Display only the first name, last name, email and phone number of all users.

SELECT first_name,last_name,email,phone FROM users;
--+------------+-----------+--------------------+------------+
--| first_name | last_name | email              | phone      |
--+------------+-----------+--------------------+------------+
--| Rahul      | Patil     | rahul@example.com  | 9000000001 |
--| Priya      | Sharma    | priya@example.com  | 9000000002 |
--| Amit       | Deshmukh  | amit@example.com   | 9000000003 |
--| Sneha      | Joshi     | sneha@example.com  | 9000000004 |
--| Rohan      | Shinde    | rohan@example.com  | 9000000005 |
--| Neha       | Pawar     | neha@example.com   | 9000000006 |
--| Akash      | Kadam     | akas@example.com   | 9000000007 |
--| Pooja      | Jadhav    | pooja@example.com  | 9000000008 |
--| Aditya     | More      | aditya@example.com | 9000000009 |
--| Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 |
--+------------+-----------+--------------------+------------+
--10 rows in set (0.00 sec)

--Q5. Display all users belonging to Pune.

SELECT * FROM users WHERE city='Pune';
--+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
--| id | first_name | last_name | email              | phone      | city | role  | is_active | department_id | created_at          |
--+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
--|  1 | Rahul      | Patil     | rahul@example.com  | 9000000001 | Pune | Admin |         1 |             1 | 2026-12-16 12:16:14 |
--|  3 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  6 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  9 | Aditya     | More      | aditya@example.com | 9000000009 | Pune | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
--4 rows in set (0.00 sec)

--Q6. Display all active STAFF members belonging to Pune.

SELECT * FROM users WHERE city='Pune' AND role='STAFF' AND is_active=1;

--+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
--| id | first_name | last_name | email              | phone      | city | role  | is_active | department_id | created_at          |
--+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
--|  3 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  6 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  9 | Aditya     | More      | aditya@example.com | 9000000009 | Pune | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
--3 rows in set (0.00 sec)

--Q7. Display all users belonging to either Mumbai or Nashik.
SELECT * from users where city='Mumbai' OR city='Nashik';

--+----+------------+-----------+--------------------+------------+--------+-------+-----------+---------------+---------------------+
--| id | first_name | last_name | email              | phone      | city   | role  | is_active | department_id | created_at          |
--+----+------------+-----------+--------------------+------------+--------+-------+-----------+---------------+---------------------+
--|  2 | Priya      | Sharma    | priya@example.com  | 9000000002 | Mumbai | STAFF |         1 |             2 | 2026-12-16 12:16:14 |
--|  4 | Sneha      | Joshi     | sneha@example.com  | 9000000004 | Nashik | STAFF |         1 |             3 | 2026-12-16 12:16:14 |
--|  5 | Rohan      | Shinde    | rohan@example.com  | 9000000005 | Mumbai | Admin |         1 |             2 | 2026-12-16 12:16:14 |
--| 10 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai | Admin |         1 |             2 | 2026-12-16 12:16:14 |
--+----+------------+-----------+--------------------+------------+--------+-------+-----------+---------------+---------------------+
--4 rows in set (0.00 sec)

--Q8. Display all users in ascending order of their first name.
SELECT * FROM users ORDER BY first_name ASC;

--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--| id | first_name | last_name | email              | phone      | city     | role  | is_active | department_id | created_at          |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--|  9 | Aditya     | More      | aditya@example.com | 9000000009 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  7 | Akash      | Kadam     | akas@example.com   | 9000000007 | Nagpur   | STAFF |         1 |             4 | 2026-12-16 12:16:14 |
--|  3 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  6 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  8 | Pooja      | Jadhav    | pooja@example.com  | 9000000008 | Kolhapur | STAFF |         1 |             5 | 2026-12-16 12:16:14 |
--|  2 | Priya      | Sharma    | priya@example.com  | 9000000002 | Mumbai   | STAFF |         1 |             2 | 2026-12-16 12:16:14 |
--|  1 | Rahul      | Patil     | rahul@example.com  | 9000000001 | Pune     | Admin |         1 |             1 | 2026-12-16 12:16:14 |
--|  5 | Rohan      | Shinde    | rohan@example.com  | 9000000005 | Mumbai   | Admin |         1 |             2 | 2026-12-16 12:16:14 |
--| 10 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai   | Admin |         1 |             2 | 2026-12-16 12:16:14 |
--|  4 | Sneha      | Joshi     | sneha@example.com  | 9000000004 | Nashik   | STAFF |         1 |             3 | 2026-12-16 12:16:14 |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--10 rows in set (0.00 sec)

--Q9. Display the five most recently added users based on their ID.
SELECT * FROM users ORDER BY id DESC LIMIT 5;

--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--| id | first_name | last_name | email              | phone      | city     | role  | is_active | department_id | created_at          |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--| 10 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai   | Admin |         1 |             2 | 2026-12-16 12:16:14 |
--|  9 | Aditya     | More      | aditya@example.com | 9000000009 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--|  8 | Pooja      | Jadhav    | pooja@example.com  | 9000000008 | Kolhapur | STAFF |         1 |             5 | 2026-12-16 12:16:14 |
--|  7 | Akash      | Kadam     | akas@example.com   | 9000000007 | Nagpur   | STAFF |         1 |             4 | 2026-12-16 12:16:14 |
--|  6 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
--5 rows in set (0.00 sec)

--Q10. Display the first name, last name and department name of all users along with their respectivedepartments.
SELECT u.first_name,u.last_name,d.department_name FROM users u JOIN departments d ON u.department_id=d.department_id;

--+------------+-----------+-----------------+
--| first_name | last_name | department_name |
--+------------+-----------+-----------------+
--| Sneha      | Joshi     | Finance         |
--| Priya      | Sharma    | HR              |
--| Rohan      | Shinde    | HR              |
--| Sakshi     | Kulkarni  | HR              |
--| Rahul      | Patil     | IT              |
--| Amit       | Deshmukh  | IT              |
--| Neha       | Pawar     | IT              |
--| Aditya     | More      | IT              |
--| Akash      | Kadam     | Marketing       |
--| Pooja      | Jadhav    | Sales           |
--+------------+-----------+-----------------+
--10 rows in set (0.00 sec)

--Q11. Display the first name, last name and email of all users working in the IT department.
SELECT u.first_name,u.last_name,u.email FROM users u JOIN departments d ON u.department_id=d.department_id WHERE d.department_name='IT';

--mysql> SELECT u.first_name,u.last_name,u.email FROM users u JOIN departments d ON u.department_id=d.department_id WHERE d.department_name='IT';
--+------------+-----------+--------------------+
--| first_name | last_name | email              |
--+------------+-----------+--------------------+
--| Rahul      | Patil     | rahul@example.com  |
--| Amit       | Deshmukh  | amit@example.com   |
--| Neha       | Pawar     | neha@example.com   |
--| Aditya     | More      | aditya@example.com |
--+------------+-----------+--------------------+
--4 rows in set (0.01 sec)

--Q12  Display the first name, last name and department location of all users working in departments located in Mumbai
SELECT u.first_name,u.last_name,d.location FROM users u JOIN departments d ON u.department_id=d.department_id WHERE d.location='Mumbai';

--+------------+-----------+----------+
--| first_name | last_name | location |
--+------------+-----------+----------+
--| Priya      | Sharma    | Mumbai   |
--| Rohan      | Shinde    | Mumbai   |
--| Sakshi     | Kulkarni  | Mumbai   |
--+------------+-----------+----------+
--3 rows in set (0.00 sec)

--Q13. Display the first name, last name and department name of all users having the ADMIN role along withtheir respective departments.
SELECT u.first_name,u.last_name,d.department_name FROM users u JOIN departments d ON u.department_id=d.department_id WHERE u.role='Admin';
--+------------+-----------+-----------------+
--| first_name | last_name | department_name |
--+------------+-----------+-----------------+
--| Rohan      | Shinde    | HR              |
--| Sakshi     | Kulkarni  | HR              |
--| Rahul      | Patil     | IT              |
--+------------+-----------+-----------------+
--3 rows in set (0.00 sec)

--Q14. Display the first name, last name, user city and department name of all users belonging to Pune.
SELECT u.first_name,u.last_name,u.city,d.department_name FROM users u JOIN departments d ON u.department_id=d.department_id WHERE u.city='Pune';

--mysql> SELECT u.first_name,u.last_name,u.city,d.department_name FROM users u JOIN departments d ON u.department_id=d.department_id WHERE u.city='Pune';
--+------------+-----------+------+-----------------+
--| first_name | last_name | city | department_name |
--+------------+-----------+------+-----------------+
--| Rahul      | Patil     | Pune | IT              |
--| Amit       | Deshmukh  | Pune | IT              |
--| Neha       | Pawar     | Pune | IT              |
--| Aditya     | More      | Pune | IT              |
----+------------+-----------+------+-----------------+
--4 rows in set (0.00 sec)

--Q15. Display all users along with their department names, sorted alphabetically by department name

SELECT
    u.*,d.department_name
FROM users u INNER JOIN departments d ON u.department_id = d.department_id
ORDER BY d.department_name ASC;

--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+-----------------+
--| id | first_name | last_name | email              | phone      | city     | role  | is_active | department_id | created_at          | department_name |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+-----------------+
--|  4 | Sneha      | Joshi     | sneha@example.com  | 9000000004 | Nashik   | STAFF |         1 |             3 | 2026-12-16 12:16:14 | Finance         |
--|  2 | Priya      | Sharma    | priya@example.com  | 9000000002 | Mumbai   | STAFF |         1 |             2 | 2026-12-16 12:16:14 | HR              |
--|  5 | Rohan      | Shinde    | rohan@example.com  | 9000000005 | Mumbai   | Admin |         1 |             2 | 2026-12-16 12:16:14 | HR              |
--| 10 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai   | Admin |         1 |             2 | 2026-12-16 12:16:14 | HR              |
--|  1 | Rahul      | Patil     | rahul@example.com  | 9000000001 | Pune     | Admin |         1 |             1 | 2026-12-16 12:16:14 | IT              |
--|  3 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 | IT              |
--|  6 | Neha       | Pawar     | neha@example.com   | 90000000₀₆ | Pune     | STAFF |         1 |             ₁ |
--|  9 | Aditya     | More      | aditya@example.com | 9000000009 | Pune     | STAFF |         1 |             1 | 2026-12-16 12:16:14 | IT              |
--|  7 | Akash      | Kadam     | akas@example.com   | 9000000007 | Nagpur   | STAFF |         1 |             4 | 2026-12-16 12:16:14 | Marketing       |
--|  8 | Pooja      | Jadhav    | pooja@example.com  | 9000000008 | Kolhapur | STAFF |         1 |             5 | 2026-12-16 12:16:14 | Sales           |
--+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+-----------------+
--10 rows in set (0.00 sec)