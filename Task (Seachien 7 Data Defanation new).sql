-- (1) Create a table named "Employees" with columns for ID (integer), 
--Name (varchar), and Salary (decimal).

create database taskk

use taskk

go
create schema empsls_new
go

create table empsls_new.Employees
(
id int ,
Employee_name varchar(20),
Salary decimal

)
-- (2) Add a new column named "Department" to the "Employees" table with data type varchar(50).

alter table empsls_new.Employees
add Department varchar(50)

--(3) Remove the "Salary" column from the "Employees" table.
alter table empsls_new.Employees
drop column Salary

--(4) Rename the "Department" column in the "Employees" table to "DeptName".
execute sp_rename 'empsls_new.Employees.Department','DeptName','column'

--(5) Create a new table called "Projects" with columns for ProjectID (integer) 
--and ProjectName (varchar).

create table empsls_new.Projects
(
Project_ID int,
Project_Name varchar(20)

)

--(6) Add a primary key constraint to the "Employees" table for the "ID" column.

alter table empsls_new.Employees
add Employee_ID int primary key

--(7) Add a unique constraint to the "Name" column in the "Employees" table.

alter table empsls_new.Employees
add Employees_Names varchar(20) unique

--(8) Create a table named "Customers" with columns for CustomerID (integer),
--FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).

create table empsls_new.Customers
(
Customer_ID int,
Customer_FirstName varchar,
Customer_LastName varchar,
Customer_Email varchar,
Customer_Status varchar
)

--(9) Add a unique constraint to the combination of "FirstName" and 
--"LastName" columns in the "Customers" table.

alter table empsls_new.Customers
add constraint UQ_Customer_FirstName_Customer_LastName
unique (Customer_FirstName,Customer_LastName)

--(10) Create a table named "Orders" with columns for OrderID (integer), 
--CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).

create table empsls_new.Orders 
(
OrderID int ,
Customer_ID int ,
OrderDate datetime,
TotalAmount decimal(5,2)

)

--(11) Add a check constraint to the "TotalAmount" column in the 
--"Orders" table to ensure that it is greater than zero.

alter table empsls_new.Orders
add constraint ch_Orders_TotalAmount 
check (TotalAmount >= 100 and TotalAmount <= 500)

--(12) Create a schema named "Sales" and move the "Orders" table into this schema.
go 
create schema Sale
go

alter schema Sale
transfer empsls_new.Orders

--(13) Rename the "Orders" table to "SalesOrders."

exec sp_rename 'Sale.Orders' , 'SalesOrders'


