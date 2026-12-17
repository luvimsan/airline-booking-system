-- by user1
-- Part (f): processing/reporting block for Bookings
SET SERVEROUTPUT ON
SET LINESIZE 200
SET PAGESIZE 100
SET FEEDBACK OFF

DECLARE
    CURSOR c_bookings IS
        SELECT p.name         AS passenger_name,
               f.flightnumber AS flight_number,
               f.destination  AS destination,
               b.bookingdate  AS booking_date,
               b.fare         AS fare,
               b.status       AS status
          FROM bookings b
          JOIN passengers p ON p.passengerid = b.passengerid
          JOIN flights f    ON f.flightid    = b.flightid
         ORDER BY b.bookingid;
    v_line VARCHAR2(200);
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Passenger', 20) || ' | ' ||
        RPAD('Flight', 10)    || ' | ' ||
        RPAD('Destination', 15) || ' | ' ||
        RPAD('Booking Date', 20) || ' | ' ||
        RPAD('Fare', 10)      || ' | ' ||
        RPAD('Status', 10)    || ' | Label'
    );
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 104, '-'));

    FOR r IN c_bookings LOOP
        v_line := RPAD(r.passenger_name, 20) || ' | ' ||
                  RPAD(r.flight_number, 10)  || ' | ' ||
                  RPAD(r.destination, 15)    || ' | ' ||
                  RPAD(TO_CHAR(r.booking_date, 'YYYY-MM-DD HH24:MI'), 20) || ' | ' ||
                  RPAD(TO_CHAR(r.fare, 'FM999999990.00'), 10) || ' | ' ||
                  RPAD(r.status, 10) || ' | ';

        IF r.status = 'CONFIRMED' THEN
            DBMS_OUTPUT.PUT_LINE(v_line || 'Seat reserved');
        ELSIF r.status = 'CANCELLED' THEN
            DBMS_OUTPUT.PUT_LINE(v_line || 'Cancelled');
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_line || 'Unknown status');
        END IF;
    END LOOP;
END;
/

SET FEEDBACK ON
