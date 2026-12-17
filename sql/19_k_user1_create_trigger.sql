-- by user1
--
-- CREATE OR REPLACE TRIGGER trg_bookings_log
-- AFTER INSERT OR UPDATE ON Bookings
-- FOR EACH ROW
-- BEGIN
--     IF INSERTING THEN
--         INSERT INTO Bookings_LOG (BookingID, ActionType)
--         VALUES (:NEW.BookingID, 'INSERT');
--
--     ELSIF UPDATING THEN
--         INSERT INTO Bookings_LOG (BookingID, ActionType)
--         VALUES (:NEW.BookingID, 'UPDATE');
--     END IF;
-- END;
-- /


-- after insertion of user2

SELECT LogID, BookingID, ActionType, ActionTime
FROM Bookings_LOG
ORDER BY LogID;

