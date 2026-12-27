-- Set 2: Airline Seat Booking
IF DB_ID('AirlineDB') IS NULL CREATE DATABASE AirlineDB;
GO
USE AirlineDB;
GO
DROP TABLE IF EXISTS dbo.Bookings;
DROP TABLE IF EXISTS dbo.Seats;
DROP TABLE IF EXISTS dbo.Passengers;
GO
CREATE TABLE dbo.Seats (
    SeatID INT PRIMARY KEY,
    SeatNo VARCHAR(5),
    SeatStatus VARCHAR(12)
);
CREATE TABLE dbo.Passengers (
    PassengerID INT PRIMARY KEY,
    PassengerName VARCHAR(50)
);
CREATE TABLE dbo.Bookings (
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    SeatID INT UNIQUE,
    PassengerID INT,
    Fare DECIMAL(10,2),
    BookingDate DATETIME DEFAULT GETDATE()
);
INSERT INTO dbo.Seats VALUES (1,'1A','AVAILABLE'),(2,'1B','AVAILABLE'),(3,'1C','AVAILABLE');
INSERT INTO dbo.Passengers VALUES (1,'Anu'),(2,'Bala');
GO
-- Reserve one seat and insert booking in the same transaction.
DECLARE @SeatID INT=1, @PassengerID INT=1, @Fare DECIMAL(10,2)=4500;
BEGIN TRY
    BEGIN TRAN;
    UPDATE dbo.Seats SET SeatStatus='BOOKED'
    WHERE SeatID=@SeatID AND SeatStatus='AVAILABLE';
    IF @@ROWCOUNT=0 THROW 51001, 'Seat is not available.', 1;

    INSERT INTO dbo.Bookings(SeatID,PassengerID,Fare)
    VALUES (@SeatID,@PassengerID,@Fare);
    COMMIT TRAN;
    PRINT 'Booking successful.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT>0 ROLLBACK TRAN;
    PRINT ERROR_MESSAGE();
END CATCH;
GO
SELECT * FROM dbo.Seats;
SELECT * FROM dbo.Bookings;
GO
