# Isolation Levels

**READ COMMITTED:** A query reads only committed data. It prevents dirty reads. A later query in the same transaction may see a newer committed value.

**SNAPSHOT:** A transaction reads a consistent version of the data from when it started. Readers usually do not block writers. If two transactions update the same row, one may receive an update conflict.

## Simple two-session idea

In SQL Server Management Studio, open two query windows.

Session 1:
```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRAN;
SELECT Balance FROM dbo.Accounts WHERE AccountID=101;
WAITFOR DELAY '00:00:10';
SELECT Balance FROM dbo.Accounts WHERE AccountID=101;
COMMIT;
```
During the wait, run in Session 2:
```sql
UPDATE dbo.Accounts SET Balance=Balance+100 WHERE AccountID=101;
```
READ COMMITTED may show the updated value in Session 1's second SELECT.

For SNAPSHOT, first enable it once:
```sql
ALTER DATABASE BankFundsDB SET ALLOW_SNAPSHOT_ISOLATION ON;
```
Then use `SET TRANSACTION ISOLATION LEVEL SNAPSHOT;` in Session 1. Both reads in that transaction use the same starting version.

**MongoDB cost:** Multi-document transactions need a replica set or sharded cluster. They add coordination, locking/version checks and extra work compared with a single-document update. Use them when both account documents must change together.
