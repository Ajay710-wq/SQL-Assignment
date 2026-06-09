create database companyDB;

use companyDB;


-- Create table for following entities and write queries for 2-15: 

-- Employee(EmpID, Name, Salary, DeptID, ManagerID, HireDate) 

-- Department(DeptID, DeptName, Location) 

CREATE TABLE Department(
DeptID INT primary key,
DeptName VARCHAR(50),
Location varchar(50)
);

create table Employee(
EmpID INT primary key,
Name VARCHAR(100),
Salary Decimal(10,2),
DeptID int,
ManagerID INT,
HireDate date,
foreign key (DeptID) references Department(DeptID),
foreign key (ManagerID) references Employee(EmpID)
);

-- Insert data into table 
INSERT INTO Department
VALUES
(1,'Sales','Bangalore'),
(2,'HR','Delhi'),
(3,'IT','Hyderabad'),
(4,'Finance','Delhi'),
(5,'Marketing','Mumbai');

INSERT INTO Employee
VALUES
(101,'Ajay',320000,1,NULL,'2022-01-15'),
(102,'Rahul',45000,2,101,'2022-03-10'),
(103,'Priya',75000,1,101,'2021-08-20'),
(104,'Sneha',55000,3,103,'2023-01-12'),
(105,'Kiran',85000,4,NULL,'2020-11-05'),
(106,'Ravi',40000,2,105,'2023-04-01'),
(107,'Neha',65000,3,105,'2021-06-17');

-- Retrieve all employees working in the Sales department. 
select e.*
from Employee e 
join Department d
on e.DeptID = d.DeptID
where d.DeptName='Sales';

-- Display the names and salaries of employees earning more than ₹50,000. 
select Name , Salary
From Employee 
Where Salary > 50000;

-- List all departments located in Bangalore. 
select * 
From Department 
Where Location='Bangalore';

-- Show employee names along with their department names. 
select e.Name,d.DeptName
From Employee e
join Department d
on e.DeptID=d.DeptID;

-- Find all employees who do not have a manager. 
Select *
From Employee
Where ManagerID Is NULL;

-- Find the average salary of employees in each department. 
Select d.DeptName,AVG(e.Salary) AS AverageSalary
From Employee e
Join Department d
on e.DeptID = d.DeptID
group by d.DeptName;

-- Display the total number of employees in each department. 
Select d.DeptName,count(e.EmpID) AS EmployeeCount
From department d
Left Join Employee e 
on d.DeptID=e.DeptID
Group BY d.DeptName;

-- Find the highest salary in each department. 
Select d.DeptName , max(Salary) AS HighestSalary
From Employee e
Join Department d
On e.DeptID=d.DeptID
Group By d.DeptName;

-- Retrieve the department with the maximum number of employees. 
Select d.DeptName,count(e.EmpID) As EmployeeCount
From Department d
Join Employee e 
on d.DeptID=e.DeptID
group by d.DeptName
order by EmployeeCount desc
limit 1;

-- Calculate the total salary paid in each department. 
select d.DeptName, sum(e.Salary) As TotalSalary
from Employee e
join Department d
on e.DeptID=d.DeptID
Group By d.DeptName;

-- List employees along with their manager names (self join). 
Select e.Name AS EmployeeName,m.Name AS ManagerName
From Employee e
Left Join Employee m
on e.ManagerID=m.EmpID;

-- Display employees and their department locations. 
Select e.Name,d.Location
From Employee e
Join Department d
on e.DeptID=d.DeptID;

-- Show employees who work in departments located in Delhi
Select e.*
from Employee e 
Join Department d
on e.DeptID=d.DeptID
where d.Location='Delhi';

-- Retrieve all departments along with employees (include departments with no employees). 
select d.DeptName,e.Name
From Department d
Left Join Employee e 
on d.DeptID=e.DeptID;


