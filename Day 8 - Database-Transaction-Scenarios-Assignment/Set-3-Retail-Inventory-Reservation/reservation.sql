-- Set 3: Retail Inventory Reservation
IF DB_ID('RetailDB') IS NULL CREATE DATABASE RetailDB;
GO
USE RetailDB;
GO
DROP TABLE IF EXISTS dbo.OrderLines;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Products;
GO
CREATE TABLE dbo.Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Stock INT,
    UnitPrice DECIMAL(10,2)
);
CREATE TABLE dbo.Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(50),
    OrderDate DATETIME DEFAULT GETDATE()
);
CREATE TABLE dbo.OrderLines (
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2)
);
INSERT INTO dbo.Products VALUES
(1,'Laptop','Electronics',10,50000),
(2,'Mouse','Electronics',20,500),
(3,'Chair','Furniture',8,3000);
GO
-- Reserve stock and create order details together.
DECLARE @OrderID INT, @Qty INT=2, @ProductID INT=1;
BEGIN TRY
    BEGIN TRAN;
    UPDATE dbo.Products SET Stock=Stock-@Qty
    WHERE ProductID=@ProductID AND Stock>=@Qty;
    IF @@ROWCOUNT=0 THROW 52001, 'Not enough stock.', 1;

    INSERT INTO dbo.Orders(CustomerName) VALUES ('Kavi');
    SET @OrderID=SCOPE_IDENTITY();
    INSERT INTO dbo.OrderLines(OrderID,ProductID,Quantity,UnitPrice)
    SELECT @OrderID,ProductID,@Qty,UnitPrice
    FROM dbo.Products WHERE ProductID=@ProductID;
    COMMIT TRAN;
    PRINT 'Order reserved.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT>0 ROLLBACK TRAN;
    PRINT ERROR_MESSAGE();
END CATCH;
GO
-- Deliberate insufficient stock test: no order or stock change remains.
BEGIN TRY
    BEGIN TRAN;
    UPDATE dbo.Products SET Stock=Stock-100
    WHERE ProductID=2 AND Stock>=100;
    IF @@ROWCOUNT=0 THROW 52002, 'Insufficient stock; order cancelled.', 1;
    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT>0 ROLLBACK TRAN;
    PRINT ERROR_MESSAGE();
END CATCH;
SELECT * FROM dbo.Products;
SELECT * FROM dbo.Orders;
SELECT * FROM dbo.OrderLines;
GO
