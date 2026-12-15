-- User 2
SET ECHO ON
SET SERVEROUTPUT ON

SELECT USER FROM dual;

-- STEP 2: USER2 locks row R (Flights)
UPDATE user1.Flights SET Price = Price WHERE FlightID = 2;

-- >>> go back to window 1 and run STEP 3 (it will hang) <<<

-- STEP 4: USER2 requests row A (Bookings); this closes the cycle
UPDATE user1.Bookings SET Fare = Fare WHERE BookingID = 1;

-- within a few seconds one session receives:
-- ORA-00060: deadlock detected while waiting for resource

ROLLBACK;