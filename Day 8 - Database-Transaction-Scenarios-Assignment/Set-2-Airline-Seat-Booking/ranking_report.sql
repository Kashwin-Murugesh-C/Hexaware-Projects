USE AirlineDB;
GO
-- Add sample bookings for ranking (use available seats).
INSERT INTO dbo.Bookings(SeatID,PassengerID,Fare)
VALUES (2,2,5000),(3,1,4500);
UPDATE dbo.Seats SET SeatStatus='BOOKED' WHERE SeatID IN (2,3);
GO
-- RANK leaves a gap after tied values; DENSE_RANK does not.
SELECT P.PassengerName, B.Fare,
       RANK() OVER (ORDER BY B.Fare DESC) AS FareRank,
       DENSE_RANK() OVER (ORDER BY B.Fare DESC) AS DenseFareRank
FROM dbo.Bookings B
JOIN dbo.Passengers P ON B.PassengerID=P.PassengerID;
GO
-- CTE with running total of revenue.
;WITH FareCTE AS
(
    SELECT B.BookingID, P.PassengerName, B.Fare, B.BookingDate
    FROM dbo.Bookings B JOIN dbo.Passengers P ON B.PassengerID=P.PassengerID
)
SELECT PassengerName, Fare,
       SUM(Fare) OVER (ORDER BY BookingDate, BookingID) AS RunningRevenue
FROM FareCTE;
GO
