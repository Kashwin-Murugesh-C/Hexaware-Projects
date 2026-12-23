-- Set 4: E-Commerce Order and Payment Analysis
IF DB_ID('Day7_Ecommerce_Analysis') IS NOT NULL
BEGIN
 ALTER DATABASE Day7_Ecommerce_Analysis SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
 DROP DATABASE Day7_Ecommerce_Analysis;
END;
GO
CREATE DATABASE Day7_Ecommerce_Analysis;
GO
USE Day7_Ecommerce_Analysis;
GO
CREATE TABLE Customers(CustomerID INT PRIMARY KEY, CustomerName VARCHAR(100), City VARCHAR(50));
CREATE TABLE Products(ProductID INT PRIMARY KEY, ProductName VARCHAR(100), Category VARCHAR(50), UnitPrice DECIMAL(10,2));
CREATE TABLE Orders(OrderID INT PRIMARY KEY, CustomerID INT REFERENCES Customers(CustomerID), OrderDate DATE, OrderStatus VARCHAR(30));
CREATE TABLE OrderItems(OrderItemID INT PRIMARY KEY, OrderID INT REFERENCES Orders(OrderID), ProductID INT REFERENCES Products(ProductID), Quantity INT, SellingPrice DECIMAL(10,2));
CREATE TABLE Payments(PaymentID INT PRIMARY KEY, OrderID INT REFERENCES Orders(OrderID), PaymentDate DATE, Amount DECIMAL(10,2), PaymentMode VARCHAR(30), PaymentStatus VARCHAR(30));
INSERT INTO Customers VALUES (1,'Ananya','Coimbatore'),(2,'Karthik','Chennai'),(3,'Meera','Bengaluru'),(4,'Arun','Coimbatore'),(5,'Divya','Hyderabad'),(6,'Vikram','Chennai');
INSERT INTO Products VALUES (101,'Wireless Mouse','Electronics',799),(102,'Keyboard','Electronics',1299),(103,'Water Bottle','Lifestyle',399),(104,'Backpack','Lifestyle',1499),(105,'USB Hub','Electronics',999),(106,'Notebook Set','Stationery',249);
INSERT INTO Orders VALUES (1001,1,'2026-01-05','Delivered'),(1002,2,'2026-01-07','Delivered'),(1003,1,'2026-01-12','Processing'),(1004,3,'2026-01-15','Delivered'),(1005,4,'2026-02-02','Cancelled'),(1006,5,'2026-02-08','Delivered'),(1007,6,'2026-02-12','Shipped'),(1008,2,'2026-02-18','Delivered');
INSERT INTO OrderItems VALUES (1,1001,101,2,749),(2,1001,103,1,379),(3,1002,102,1,1249),(4,1002,106,3,229),(5,1003,104,1,1399),(6,1004,105,2,949),(7,1004,103,2,379),(8,1005,102,1,1299),(9,1006,104,1,1449),(10,1006,106,2,229),(11,1007,101,1,749),(12,1008,105,1,949),(13,1008,102,1,1249);
INSERT INTO Payments VALUES (501,1001,'2026-01-05',1877,'UPI','Paid'),(502,1002,'2026-01-07',1936,'Card','Paid'),(503,1003,'2026-01-12',1399,'UPI','Pending'),(504,1004,'2026-01-15',2656,'Card','Paid'),(505,1005,'2026-02-02',1299,'NetBanking','Refunded'),(506,1006,'2026-02-08',1907,'UPI','Paid'),(507,1007,'2026-02-12',749,'Card','Pending'),(508,1008,'2026-02-18',2198,'UPI','Paid');
GO
