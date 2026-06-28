-------Create Database & Tables

CREATE DATABASE StudentPracticeDB;
GO

USE StudentPracticeDB;
GO

-- Departments
CREATE TABLE Departments (
 DeptID INT PRIMARY KEY,
 DeptName VARCHAR(50),
 Location VARCHAR(50)
);

INSERT INTO Departments VALUES
(1,'IT','Chennai'),
(2,'HR','Bangalore'),
(3,'Finance','Mumbai'),
(4,'Sales','Delhi');

-- Employees
CREATE TABLE Employees (
 EmpID INT PRIMARY KEY IDENTITY(1,1),
 EmpName VARCHAR(100),
 DeptID INT,
 Salary DECIMAL(10,2),
 JoinDate DATE,
 City VARCHAR(50),
 FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

INSERT INTO Employees (EmpName,DeptID,Salary,JoinDate,City) VALUES
('Arjun Kumar',1,75000,'2020-01-15','Chennai'),
('Priya Sharma',2,55000,'2019-06-01','Bangalore'),
('Ravi Verma',1,82000,'2021-03-10','Chennai'),
('Sneha Nair',3,68000,'2018-11-20','Mumbai'),
('Karthik Raj',4,91000,'2017-07-05','Delhi');

-- Sales
CREATE TABLE Sales (
 SaleID INT PRIMARY KEY IDENTITY(1,1),
 EmpID INT,
 Amount DECIMAL(12,2),
 SaleDate DATE,
 Region VARCHAR(50),
 FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

INSERT INTO Sales (EmpID,Amount,SaleDate,Region) VALUES
(5,120000,'2024-01-10','North'),
(5,140000,'2024-02-05','North');


-----------DDL TASKS--------

CREATE TABLE ProductInventory (
 ProductID INT PRIMARY KEY,
 ProductName VARCHAR(100) NOT NULL,
 Category VARCHAR(50),
 Price DECIMAL(10,2),
 StockQty INT DEFAULT 0,
 CreatedDate DATE,
 CHECK (Price > 0),
 CHECK (StockQty >= 0)
);


-----------OrderDetails-----------
CREATE TABLE OrderDetails (
 OrderID INT,
 ProductID INT,
 Quantity INT,
 UnitPrice DECIMAL(10,2),
 PRIMARY KEY (OrderID, ProductID),
 FOREIGN KEY (ProductID) REFERENCES ProductInventory(ProductID)
);


---------------Attendance----------
CREATE TABLE Attendance (
 AttendID INT IDENTITY(1,1),
 EmpID INT,
 AttDate DATE,
 Status VARCHAR(10),
 CHECK (Status IN ('Present','Absent','Leave')),
 FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

----------ALTER TABLE---------
ALTER TABLE Employees ADD Email VARCHAR(150);
SELECT TOP 1 Email FROM Employees;

UPDATE Employees SET Email = 'arjun@gmail.com' WHERE EmpID = 1;
UPDATE Employees SET Email = 'priya@gmail.com' WHERE EmpID = 2;
UPDATE Employees SET Email = 'ravi@gmail.com' WHERE EmpID = 3;
UPDATE Employees SET Email = 'sneha@gmail.com' WHERE EmpID = 4;
UPDATE Employees SET Email = 'karthik@gmail.com' WHERE EmpID = 5;

ALTER TABLE Employees
ADD CONSTRAINT UQ_Employees_Email UNIQUE (Email);

SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Employees';

---------INSERT TASKS--------
INSERT INTO ProductInventory VALUES
(1,'Laptop','Electronics',60000,10,'2024-01-01'),
(2,'Phone','Electronics',30000,20,'2024-01-01'),
(3,'Chair','Furniture',2000,15,'2024-01-01');


---------top 3 highest salary-----------
SELECT TOP 3 * 
FROM Employees
ORDER BY Salary DESC;


--------salary between-----------
SELECT * 
FROM Employees
WHERE Salary BETWEEN 60000 AND 85000;


---------join-----------
SELECT e.EmpName, d.DeptName, d.Location, e.Salary
FROM Employees e
INNER JOIN Departments d
ON e.DeptID = d.DeptID;

----group by----
SELECT DeptID, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID;


-------subquery--------
SELECT *
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

---------update---------
UPDATE Employees
SET Salary = Salary * 1.10
WHERE DeptID = 1;

-------delete------
DELETE FROM Sales
WHERE SaleDate < '2024-02-01';

------------window function--------
SELECT EmpName, Salary,
RANK() OVER (ORDER BY Salary DESC) AS RankSalary
FROM Employees;


-------row_numbers---------
SELECT EmpName,
ROW_NUMBER() OVER (ORDER BY JoinDate) AS RowNum
FROM Employees;

--------LAG----------

SELECT EmpID, Amount,
LAG(Amount) OVER (ORDER BY SaleDate) AS PrevSale
FROM Sales;

