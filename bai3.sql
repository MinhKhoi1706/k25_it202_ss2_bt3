CREATE DATABASE customer_bt3;
USE customer_bt3;

CREATE TABLE CUSTOMERS ( 
	CustomerID INT PRIMARY KEY,  -- thiếu auto_increment phải tự nhập dễ bị trùng
	FullName VARCHAR(106),  -- thiếu not null dẫn đến lưu khách hàng ko có tên
	Email VARCHAR(100),  -- thiếu not null có email mới gửi đc, nên có unique để tránh trùng email
	Age INT -- thiếu CHECK (Age >= 0)
);

ALTER TABLE CUSTOMERS
MODIFY CustomerID INT AUTO_INCREMENT;

ALTER TABLE CUSTOMERS
MODIFY FullName VARCHAR(106) NOT NULL;

ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
ADD CONSTRAINT unique_email UNIQUE (Email);

ALTER TABLE CUSTOMERS
MODIFY Age INT CHECK (Age >= 0);