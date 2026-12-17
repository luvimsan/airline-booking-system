-- User 1
--SELECT USER FROM dual;

-- SELECT BookingID, FlightID, Fare FROM Bookings WHERE BookingID = 101;
-- SELECT FlightID, FlightNumber, Price FROM Flights WHERE FlightID = 2;

-- STEP 1: USER1 locks row A (Bookings)
-- UPDATE Bookings SET Fare = Fare WHERE BookingID = 101;

-- >>> go to window 2 and run STEP 2 <<<

-- STEP 3: USER1 requests row R (Flights); this will WAIT
--UPDATE Flights SET Price = Price WHERE FlightID = 2;

-- >>> go to window 2 and run STEP 4 <<<
-- one window gets ORA-00060; screenshot it

-- ROLLBACK;
