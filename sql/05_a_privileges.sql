CONNECT user1/User1_123@localhost:1521/FREEPDB1

GRANT SELECT ON Flights TO user2 WITH GRANT OPTION;
GRANT SELECT ON Passengers TO user2;
GRANT SELECT ON Bookings TO user2;
GRANT SELECT ON Bookings_LOG TO user2;
GRANT INSERT, UPDATE ON Bookings TO user2;
GRANT UPDATE ON Flights TO user2;
GRANT EXECUTE ON create_booking TO user2;

CONNECT user2/User2_123@localhost:1521/FREEPDB1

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

GRANT SELECT ON user1.Flights TO manager_user;

CONNECT user1/User1_123@localhost:1521/FREEPDB1

SELECT grantee, table_name, privilege, grantable
FROM USER_TAB_PRIVS_MADE ORDER BY grantee, table_name, privilege;

CONNECT sys/1321@localhost:1521/FREEPDB1 AS SYSDBA

SELECT grantee, privilege, admin_option FROM DBA_SYS_PRIVS
WHERE grantee IN ('MANAGER_ROLE','USER1','USER2') ORDER BY grantee, privilege;

SELECT grantee, granted_role FROM DBA_ROLE_PRIVS WHERE grantee = 'MANAGER_USER';

SELECT grantee, grantor, table_name, privilege, grantable
FROM dba_tab_privs
WHERE owner = 'USER1' AND grantee IN ('USER2','MANAGER_USER')
ORDER BY grantee, table_name, privilege;