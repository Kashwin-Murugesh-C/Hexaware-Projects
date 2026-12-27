USE BankFundsDB;
GO
-- Monthly statement with ROW_NUMBER and previous balance using LAG.
;WITH StatementCTE AS
(
    SELECT AccountID, TransactionID, TransactionDate, TransactionType,
           Amount, BalanceAfter,
           ROW_NUMBER() OVER
             (PARTITION BY AccountID, YEAR(TransactionDate), MONTH(TransactionDate)
              ORDER BY TransactionDate, TransactionID) AS RowNo,
           LAG(BalanceAfter) OVER
             (PARTITION BY AccountID ORDER BY TransactionDate, TransactionID) AS PreviousBalance
    FROM dbo.BankTransactions
)
SELECT AccountID, TransactionDate, TransactionType, Amount,
       PreviousBalance, BalanceAfter, RowNo
FROM StatementCTE
ORDER BY AccountID, TransactionDate;
GO
