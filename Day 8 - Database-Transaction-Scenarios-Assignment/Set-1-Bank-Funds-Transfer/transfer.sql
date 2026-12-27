-- Set 1: Bank Funds Transfer
IF DB_ID('BankFundsDB') IS NULL CREATE DATABASE BankFundsDB;
GO
USE BankFundsDB;
GO
DROP TABLE IF EXISTS dbo.BankTransactions;
DROP TABLE IF EXISTS dbo.Accounts;
GO
CREATE TABLE dbo.Accounts (
    AccountID INT PRIMARY KEY,
    AccountName VARCHAR(50),
    Balance DECIMAL(10,2),
    AccountStatus VARCHAR(10)
);
CREATE TABLE dbo.BankTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT,
    TransactionDate DATETIME DEFAULT GETDATE(),
    TransactionType VARCHAR(10),
    Amount DECIMAL(10,2),
    BalanceAfter DECIMAL(10,2)
);
INSERT INTO dbo.Accounts VALUES
(101,'Anu',10000,'ACTIVE'),
(102,'Bala',5000,'ACTIVE'),
(103,'Blocked Account',3000,'BLOCKED');
GO

-- Task 1: Transfer money
DECLARE @FromID INT = 101, @ToID INT = 102, @Amount DECIMAL(10,2) = 1000;
BEGIN TRY
    BEGIN TRAN;
    IF NOT EXISTS (SELECT 1 FROM dbo.Accounts WHERE AccountID=@FromID AND AccountStatus='ACTIVE')
        THROW 50001, 'Sender account is not active.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.Accounts WHERE AccountID=@ToID AND AccountStatus='ACTIVE')
        THROW 50002, 'Receiver account is not active.', 1;
    IF (SELECT Balance FROM dbo.Accounts WHERE AccountID=@FromID) < @Amount
        THROW 50003, 'Insufficient balance.', 1;

    UPDATE dbo.Accounts SET Balance=Balance-@Amount WHERE AccountID=@FromID;
    UPDATE dbo.Accounts SET Balance=Balance+@Amount WHERE AccountID=@ToID;
    INSERT INTO dbo.BankTransactions(AccountID,TransactionType,Amount,BalanceAfter)
    SELECT AccountID,'TRANSFER',@Amount,Balance FROM dbo.Accounts
    WHERE AccountID IN (@FromID,@ToID);
    COMMIT TRAN;
    PRINT 'Transfer successful.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- Task 2: Deliberate failure after debit. Balance is restored by ROLLBACK.
SELECT * INTO #BeforeTransfer FROM dbo.Accounts WHERE AccountID IN (101,102);
BEGIN TRY
    BEGIN TRAN;
    UPDATE dbo.Accounts SET Balance=Balance-500 WHERE AccountID=101;
    THROW 50004, 'Test failure after debit.', 1;
    UPDATE dbo.Accounts SET Balance=Balance+500 WHERE AccountID=102;
    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    PRINT 'Expected rollback: ' + ERROR_MESSAGE();
END CATCH;
SELECT A.AccountID, B.Balance AS BeforeBalance, A.Balance AS AfterBalance
FROM dbo.Accounts A JOIN #BeforeTransfer B ON A.AccountID=B.AccountID;
DROP TABLE #BeforeTransfer;
GO

-- Task 3: SAVE TRANSACTION rolls back only the fee step.
BEGIN TRY
    BEGIN TRAN;
    UPDATE dbo.Accounts SET Balance=Balance-200 WHERE AccountID=101;
    UPDATE dbo.Accounts SET Balance=Balance+200 WHERE AccountID=102;
    SAVE TRANSACTION AfterTransfer;
    BEGIN TRY
        UPDATE dbo.Accounts SET Balance=Balance-50 WHERE AccountID=101;
        THROW 50005, 'Fee posting failed.', 1;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION AfterTransfer;
        PRINT 'Fee rolled back; transfer kept.';
    END CATCH;
    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    PRINT ERROR_MESSAGE();
END CATCH;
SELECT * FROM dbo.Accounts;
GO
