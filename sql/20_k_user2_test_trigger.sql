-- by user2

INSERT INTO user1.Bookings
    (BookingID, FlightID, PassengerID, BookingDate, Fare, Status)
VALUES
    (106, 1, 1, SYSDATE,
     (SELECT Price FROM user1.Flights WHERE FlightID = 1),
     'CONFIRMED');

UPDATE user1.Bookings
SET Status = 'CANCELLED'
WHERE BookingID = 106;

COMMIT;

