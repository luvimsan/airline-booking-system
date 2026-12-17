-- by user2

INSERT INTO user1.Bookings (BookingID, FlightID, PassengerID, BookingDate, Fare, Status)
VALUES (101, 1, 1, SYSDATE, (SELECT Price FROM user1.Flights WHERE FlightID = 1), 'CONFIRMED');

INSERT INTO user1.Bookings (BookingID, FlightID, PassengerID, BookingDate, Fare, Status)
VALUES (102, 2, 2, SYSDATE, (SELECT Price FROM user1.Flights WHERE FlightID = 2), 'CONFIRMED');

INSERT INTO user1.Bookings (BookingID, FlightID, PassengerID, BookingDate, Fare, Status)
VALUES (103, 2, 3, SYSDATE, (SELECT Price FROM user1.Flights WHERE FlightID = 2), 'CONFIRMED');

INSERT INTO user1.Bookings (BookingID, FlightID, PassengerID, BookingDate, Fare, Status)
VALUES (104, 3, 4, SYSDATE, (SELECT Price FROM user1.Flights WHERE FlightID = 3), 'CANCELLED');

INSERT INTO user1.Bookings (BookingID, FlightID, PassengerID, BookingDate, Fare, Status)
VALUES (105, 4, 5, SYSDATE, (SELECT Price FROM user1.Flights WHERE FlightID = 4), 'CONFIRMED');

COMMIT;
