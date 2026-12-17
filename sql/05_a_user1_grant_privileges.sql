-- by user1
GRANT CREATE SESSION TO user2 WITH ADMIN OPTION;

GRANT SELECT ON Flights TO user2 WITH GRANT OPTION;

GRANT SELECT ON Passengers TO user2;

GRANT SELECT ON Bookings TO user2;

GRANT INSERT, UPDATE ON Bookings TO user2;

GRANT UPDATE ON Flights TO user2;

SELECT grantee, table_name, privilege, grantable
FROM USER_TAB_PRIVS_MADE
ORDER BY grantee, table_name, privilege;

