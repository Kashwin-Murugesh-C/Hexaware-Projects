USE Day7_Ecommerce_Analysis;
GO
-- 1. Orders with customer details
SELECT o.OrderID,c.CustomerName,o.OrderDate,o.OrderStatus FROM Orders o JOIN Customers c ON o.CustomerID=c.CustomerID;
-- 2. All customers, including those without orders
SELECT c.CustomerID,c.CustomerName,o.OrderID FROM Customers c LEFT JOIN Orders o ON c.CustomerID=o.CustomerID;
-- 3. Order items with product names and line totals
SELECT oi.OrderID,p.ProductName,oi.Quantity,oi.SellingPrice,oi.Quantity*oi.SellingPrice AS LineTotal FROM OrderItems oi JOIN Products p ON oi.ProductID=p.ProductID;
-- 4. Total value of each order
SELECT o.OrderID,c.CustomerName,SUM(oi.Quantity*oi.SellingPrice) AS OrderValue FROM Orders o JOIN Customers c ON o.CustomerID=c.CustomerID JOIN OrderItems oi ON o.OrderID=oi.OrderID GROUP BY o.OrderID,c.CustomerName;
-- 5. Orders with payment information
SELECT o.OrderID,p.PaymentMode,p.Amount,p.PaymentStatus FROM Orders o LEFT JOIN Payments p ON o.OrderID=p.OrderID;
-- 6. Customers who placed orders
SELECT CustomerID,CustomerName FROM Customers WHERE CustomerID IN (SELECT CustomerID FROM Orders);
-- 7. Products priced above average
SELECT ProductID,ProductName,UnitPrice FROM Products WHERE UnitPrice>(SELECT AVG(UnitPrice) FROM Products);
-- 8. Orders above average order value
WITH T AS (SELECT OrderID,SUM(Quantity*SellingPrice) AS OrderValue FROM OrderItems GROUP BY OrderID) SELECT OrderID,OrderValue FROM T WHERE OrderValue>(SELECT AVG(OrderValue) FROM T);
-- 9. Customers with successful payments
SELECT DISTINCT c.CustomerID,c.CustomerName FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID JOIN Payments p ON o.OrderID=p.OrderID WHERE p.PaymentStatus='Paid';
-- 10. Revenue by product category for paid orders
SELECT pr.Category,SUM(oi.Quantity*oi.SellingPrice) AS PaidRevenue FROM Products pr JOIN OrderItems oi ON pr.ProductID=oi.ProductID JOIN Payments p ON oi.OrderID=p.OrderID WHERE p.PaymentStatus='Paid' GROUP BY pr.Category;
-- 11. Customers whose total spend exceeds 2000
SELECT c.CustomerID,c.CustomerName,SUM(oi.Quantity*oi.SellingPrice) AS TotalSpend FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID JOIN OrderItems oi ON o.OrderID=oi.OrderID GROUP BY c.CustomerID,c.CustomerName HAVING SUM(oi.Quantity*oi.SellingPrice)>2000;
-- 12. Products never ordered
SELECT p.ProductID,p.ProductName FROM Products p LEFT JOIN OrderItems oi ON p.ProductID=oi.ProductID WHERE oi.ProductID IS NULL;
-- 13. Rank orders by value
WITH T AS (SELECT OrderID,SUM(Quantity*SellingPrice) AS OrderValue FROM OrderItems GROUP BY OrderID) SELECT OrderID,OrderValue,DENSE_RANK() OVER(ORDER BY OrderValue DESC) AS ValueRank FROM T;
-- 14. Most frequently used payment mode
SELECT TOP 1 WITH TIES PaymentMode,COUNT(*) AS PaymentCount FROM Payments GROUP BY PaymentMode ORDER BY COUNT(*) DESC;
-- 15. Customers with at least one order lacking a paid payment
SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE EXISTS(SELECT 1 FROM Orders o WHERE o.CustomerID=c.CustomerID AND NOT EXISTS(SELECT 1 FROM Payments p WHERE p.OrderID=o.OrderID AND p.PaymentStatus='Paid'));
GO
