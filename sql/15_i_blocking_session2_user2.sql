-- user2

UPDATE user1.Bookings
SET Fare = Fare + 2
WHERE BookingID = 101;

-- only commit after commiting on user1
-- COMMIT;
