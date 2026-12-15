-- User 1
SET ECHO ON
SET SERVEROUTPUT ON

SELECT USER FROM dual;

SELECT BookingID, FlightID, Fare FROM Bookings WHERE BookingID = 1;
SELECT FlightID, FlightNumber, Price FROM Flights WHERE FlightID = 2;

-- STEP 1: USER1 locks row A (Bookings)
UPDATE Bookings SET Fare = Fare WHERE BookingID = 1;

-- >>> now go to window 2 and run STEP 2 <<<

-- STEP 3: USER1 requests row R (Flights); this will WAIT
UPDATE Flights SET Price = Price WHERE FlightID = 2;

-- >>> now go to window 2 and run STEP 4 <<<
-- one session gets ORA-00060; if it appears here, take the screenshot

ROLLBACK;