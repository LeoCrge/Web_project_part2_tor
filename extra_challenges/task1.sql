Create table employees (
EmpID int primary key auto_increment ,
FirstName varchar(40) not null,
LastName varchar(40) not null,
Email varchar(50) not null unique,
JobTitle varchar(40) not null,
HireDate Date not null,
Salary Decimal (10, 2) check (salary between 15000 and 50000)
);

Create table customers (
CustID int primary key auto_increment,
FirstName varchar(40) not null,
LastName varchar(40) not null,
Email varchar(50) not null unique,
Province varchar(40) not null default 'Ontario',
City varchar(40) not null
);

