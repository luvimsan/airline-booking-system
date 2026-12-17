-- user1
SET LINESIZE 200
SET PAGESIZE 100
COLUMN table_name FORMAT A15
COLUMN constraint_name FORMAT A28
COLUMN constraint_type FORMAT A4
COLUMN search_condition_vc FORMAT A45


SELECT
    f.FlightID,
    f.FlightNumber,
    f.Destination,
    f.SeatCapacity,
    COUNT(b.BookingID) AS Seats_Sold,
    f.SeatCapacity - COUNT(b.BookingID) AS Seats_Remaining,
    NVL(SUM(b.Fare), 0) AS Revenue
FROM Flights f
LEFT JOIN Bookings b
    ON f.FlightID = b.FlightID
    AND b.Status = 'CONFIRMED'
GROUP BY
    f.FlightID,
    f.FlightNumber,
    f.Destination,
    f.SeatCapacity
ORDER BY f.FlightNumber;
