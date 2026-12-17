-- by user1

-- average fare for a destination
CREATE OR REPLACE FUNCTION avg_fare_by_destination (
    p_destination IN flights.destination%TYPE
) RETURN NUMBER
IS
    v_avg NUMBER;
BEGIN
    SELECT NVL(ROUND(AVG(b.fare), 2), 0)
      INTO v_avg
      FROM bookings b
      JOIN flights f ON f.flightid = b.flightid
     WHERE UPPER(f.destination) = UPPER(p_destination)
       AND b.status <> 'CANCELLED';
    RETURN v_avg;
END;
/

-- total fare for a passenger
CREATE OR REPLACE FUNCTION total_fare_by_passenger (
    p_passenger_id IN passengers.passengerid%TYPE
) RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(fare), 0)
      INTO v_total
      FROM bookings
     WHERE passengerid = p_passenger_id
       AND status <> 'CANCELLED';
    RETURN v_total;
END;
/

-- most booked flight (tie: smallest flightid)
CREATE OR REPLACE FUNCTION most_booked_flight
RETURN VARCHAR2
IS
    v_number flights.flightnumber%TYPE;
BEGIN
    SELECT f.flightnumber
      INTO v_number
      FROM flights f
      JOIN bookings b ON b.flightid = f.flightid
     WHERE b.status <> 'CANCELLED'
     GROUP BY f.flightid, f.flightnumber
     ORDER BY COUNT(*) DESC, f.flightid
     FETCH FIRST 1 ROW ONLY;
    RETURN v_number;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/

-- test data, removed by the rollback at the end
INSERT INTO bookings (flightid, passengerid, fare) VALUES (1, 1, 450);
INSERT INTO bookings (flightid, passengerid, fare) VALUES (1, 2, 450);
INSERT INTO bookings (flightid, passengerid, fare) VALUES (2, 1, 480);
INSERT INTO bookings (flightid, passengerid, fare, status) VALUES (3, 1, 390, 'CANCELLED');

SELECT avg_fare_by_destination('Cairo')  AS cairo_avg  FROM dual;
SELECT avg_fare_by_destination('London') AS london_avg FROM dual;
SELECT total_fare_by_passenger(1)        AS p1_total   FROM dual;
SELECT most_booked_flight()              AS top_flight FROM dual;

ROLLBACK;
