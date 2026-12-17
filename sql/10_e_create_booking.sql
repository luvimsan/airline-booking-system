-- by user1
CREATE OR REPLACE PROCEDURE create_booking (
    p_flight_id    IN bookings.flightid%TYPE,
    p_passenger_id IN bookings.passengerid%TYPE
) AS
    v_price    flights.price%TYPE;
    v_capacity flights.seatcapacity%TYPE;
    v_count    NUMBER;
BEGIN

    BEGIN
        SELECT price, seatcapacity INTO v_price, v_capacity
        FROM flights WHERE flightid = p_flight_id
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002, 'Flight not found');
    END;

    SELECT COUNT(*) INTO v_count
    FROM passengers WHERE passengerid = p_passenger_id;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Passenger not found');
    END IF;

    SELECT COUNT(*) INTO v_count
    FROM bookings
    WHERE flightid = p_flight_id AND status = 'CONFIRMED';

    IF v_count >= v_capacity THEN
        RAISE_APPLICATION_ERROR(-20001, 'Flight is fully booked');
    END IF;

    INSERT INTO bookings (flightid, passengerid, bookingdate, fare, status)
    VALUES (p_flight_id, p_passenger_id, SYSDATE, v_price, 'CONFIRMED');
END;
/
SHOW ERRORS
