Create table Customers (
CustId int primary key auto_increment,
FName varchar(20),
LName varchar(20),
Email varchar(50) not null unique,
Province varchar(40) not null,
BirthDate date not null,
City varchar(40) not null
);

create table invoices (
InvId int primary key auto_increment,
InvDate date not null,
InvNote varchar(50),
InvDiscount decimal(3, 2),
InvTotal decimal(5,2),
CustId int,
foreign key (CustId) references Customers(CustId)
);

alter table invoices
Drop column InvDiscount;

alter table customers
modify FName varchar(40) not null,
modify LName varchar(40) not null,
add column phone varchar(20) after email;


INSERT INTO Customers (FName, LName, Email, Province, BirthDate, City)
VALUES 
('Alice', 'Wong', 'alice.wong@example.com', 'Ontario', '1990-05-15', 'Toronto'),
('Bob', 'Smith', 'bob.smith@testmail.com', 'British Columbia', '1985-08-22', 'Vancouver'),
('Carol', 'Danvers', 'c.danvers@hero.net', 'Quebec', '1992-12-01', 'Montreal'),
('David', 'Miller', 'dave.m@work.org', 'Alberta', '1988-03-30', 'Calgary');


INSERT INTO Invoices (InvDate, InvNote, InvTotal, CustID)
VALUES 
('2023-10-01', 'Web Design Services', 500.00, 1),   /* Linked to Alice (ID 1) */
('2023-10-02', 'Consulting Fee', 250.50, 2),       /* Linked to Bob (ID 2) */
('2023-10-05', 'Hardware Purchase', 1200.00, 3),   /* Linked to Carol (ID 3) */
('2023-10-10', 'Monthly Subscription', 29.99, 4);	  /* Linked to David (ID 4) */

update Customers 
set LName = 'Bang'
where id=1;

update invoices 
set InvDate='2025-10-01'
where id = 2;

select concat(c.FName,'', c.LName) as 'Full Name',
	i.InvDate,
	i.InvNote,
	i.InvTotal
from customers c
join invoices i on c.custid = i.custid;

SELECT 
    CONCAT(c.FirstName, ' ', c.LastName) AS 'Full Name',
    i.InvoiceTotal
FROM Customers c
JOIN Invoices i ON c.CustomerID = i.CustomerID
WHERE i.InvoiceTotal = (SELECT MAX(InvoiceTotal) FROM Invoices);

SELECT 
    CONCAT(FirstName, ' ', LastName) AS 'Full Name',
    BirthDate
FROM Customers
ORDER BY BirthDate ASC;

SELECT 
    Customers.FirstName, 
    Customers.LastName, 
    Customers.City, 
    Invoices.InvoiceTotal
FROM Customers
INNER JOIN Invoices ON Customers.CustomerID = Invoices.CustomerID
WHERE Customers.Province = 'Ontario';