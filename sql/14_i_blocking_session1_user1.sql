-- by user1
UPDATE Bookings
SET Fare = Fare + 1
WHERE BookingID = 101;

-- after checking with user2 and manager commit this here
-- commit

-- verify after blocking it was released
-- SELECT BookingID, Fare
-- FROM Bookings
-- WHERE BookingID = 101;
