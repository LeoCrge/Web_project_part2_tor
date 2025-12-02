insert into employees (FirstName, LastName, Email, JobTitle, HireDate, Salary)
values
('John', 'Doe', 'john.doe@example.com', 'Software Engineer', '2023-01-15', 48000.00),
('Sarah', 'Smith', 'sarah.smith@example.com', 'Data Analyst', '2023-03-22', 35500.50),
('Michael', 'Brown', 'm.brown@example.com', 'Junior Admin', '2023-06-01', 16000.00);

Select * from employees;
Select avg(salary) from employees group by JobTitle;


insert into customers (FirstName, LastName, Email, Province, City)
values
('Rayan', 'Boumedine', 'nsi@gmail.com', 'Ontario', 'Toronto'),
('Coco', 'Tolisso', 'coco@example.com', 'Rhone', 'Lyon'),
('Rayan', 'Cherki', 'cherki@mancity.com', 'England', 'Manchester');

Update customers set LastName = 'BoumBoum' where CustID = 1;
Select * from customers;