-- by user1
-- Part (e): test CREATE_BOOKING
SET SERVEROUTPUT ON

-- Test 1: successful booking
DECLARE
    v_flight_id flights.flightid%TYPE;
BEGIN
    SELECT flightid INTO v_flight_id FROM flights WHERE flightnumber = 'AB101';

    create_booking(v_flight_id, 1);
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Booking created successfully');
END;
/

-- Test 2: failing booking (AB501 has only 2 seats)
DECLARE
    v_flight_id flights.flightid%TYPE;
BEGIN
    SELECT flightid INTO v_flight_id FROM flights WHERE flightnumber = 'AB501';

    create_booking(v_flight_id, 2);  -- seat 1
    create_booking(v_flight_id, 3);  -- seat 2
    COMMIT;

    create_booking(v_flight_id, 4);  -- should fail
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        ROLLBACK;
END;
/

SELECT * FROM bookings;