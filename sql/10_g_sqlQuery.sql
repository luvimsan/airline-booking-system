SELECT
    f.FlightID,
    f.FlightNumber,
    f.Destination,
    f.SeatCapacity,

    COUNT(b.BookingID) AS Seats_Sold,

    f.SeatCapacity - COUNT(b.BookingID)
        AS Seats_Remaining,

    NVL(SUM(b.Fare), 0) AS Revenue --function to deal with NULL values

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
