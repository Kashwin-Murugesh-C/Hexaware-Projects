USE RetailDB;
GO
-- Monthly sales sample data.
DROP TABLE IF EXISTS dbo.MonthlySales;
CREATE TABLE dbo.MonthlySales (
    SalesID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    SalesMonth DATE,
    QuantitySold INT
);
INSERT INTO dbo.MonthlySales(ProductID,SalesMonth,QuantitySold) VALUES
(1,'2026-01-01',5),(1,'2026-02-01',8),
(2,'2026-01-01',12),(2,'2026-02-01',10),
(3,'2026-01-01',4),(3,'2026-02-01',6);
GO
-- Correlated subquery: stock below category average.
SELECT P.ProductName,P.Category,P.Stock
FROM dbo.Products P
WHERE P.Stock < (
    SELECT AVG(CAST(P2.Stock AS DECIMAL(10,2)))
    FROM dbo.Products P2 WHERE P2.Category=P.Category
);
GO
-- CTE and ROW_NUMBER: top three products in each category.
;WITH SalesCTE AS (
    SELECT P.ProductID,P.ProductName,P.Category,
           SUM(M.QuantitySold) AS TotalSales
    FROM dbo.Products P JOIN dbo.MonthlySales M ON P.ProductID=M.ProductID
    GROUP BY P.ProductID,P.ProductName,P.Category
),
RankedCTE AS (
    SELECT *, ROW_NUMBER() OVER
      (PARTITION BY Category ORDER BY TotalSales DESC) AS RowNum
    FROM SalesCTE
)
SELECT * FROM RankedCTE WHERE RowNum<=3;
GO
-- Previous and next month sales.
SELECT P.ProductName,M.SalesMonth,M.QuantitySold,
       LAG(M.QuantitySold) OVER
         (PARTITION BY M.ProductID ORDER BY M.SalesMonth) AS PreviousMonth,
       LEAD(M.QuantitySold) OVER
         (PARTITION BY M.ProductID ORDER BY M.SalesMonth) AS NextMonth,
       M.QuantitySold-LAG(M.QuantitySold) OVER
         (PARTITION BY M.ProductID ORDER BY M.SalesMonth) AS MonthlyChange
FROM dbo.MonthlySales M JOIN dbo.Products P ON M.ProductID=P.ProductID
ORDER BY P.ProductName,M.SalesMonth;
GO
