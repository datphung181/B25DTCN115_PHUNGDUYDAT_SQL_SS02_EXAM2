-- vấn đề là hiện tại thì tên khách hàng đang thiếu kiểm tra trống, email chưa check trùng, tuổi chưa ktra dưới 0

CREATE DATABASE customers_database;
USE customers_database; 

CREATE TABLE customers(
	customer_id INT PRIMARY KEY,
	fullname VARCHAR(100),
    email VARCHAR(100),
    age INT
);

ALTER TABLE customers
MODIFY COLUMN fullname VARCHAR(100) NOT NULL,
MODIFY COLUMN email VARCHAR(100) UNIQUE,
MODIFY COLUMN age INT CHECK(age>0);