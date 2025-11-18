create database btth;
use btth;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(255),
    Email VARCHAR(255),
    RegistrationDate DATE,
    City VARCHAR(100),
    Statuss VARCHAR(50) -- Ví dụ: 'Active', 'Inactive', 'Potential'
);
INSERT INTO Customers (CustomerID, FullName, Email, RegistrationDate, City, Statuss) 
VALUES
(1, 'Nguyen Van An', 'an.nguyen@email.com', '2023-01-15', 'Ho Chi Minh', 'Active'),
(2, 'Tran Thi Ba', 'ba.tran@email.com', '2023-02-20', 'Hanoi', 'Active'),
(3, 'Le Van Cuong', 'cuong.le@email.com', '2023-02-25', 'Da Nang', 'Inactive'),
(4, 'Pham Thi Dung', 'dung.pham@email.com', '2023-03-10', 'Hanoi', 'Potential'),
(5, 'Hoang Van Em', 'em.hoang@email.com', '2023-04-01', 'Ho Chi Minh', 'Active');
-- NHIỆM VỤ 1
insert into Customers
value ( '6','Ly Thi Giạng','giang.ly@email.com','2023-05-20','Can Tho', 'Potential');
-- NHIỆM VỤ 2
select FullName, Email
from customers;
select distinct City
from customers;
select * from customers
order by registrationdate desc;
select * from customers c
WHERE city = 'Hanoi';
select * from customers c
where city = 'Ho Chi Minh' and Statuss = 'active';
-- NHIỆM VỤ 3
update customers 
set statuss= 'active'
where customerid = '3';
select * from customers c
where customerid = '3';
delete from customers c
where customerid = '4';







