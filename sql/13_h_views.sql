-- by user1
SET LINESIZE 200
SET PAGESIZE 100
COLUMN table_name FORMAT A15
COLUMN constraint_name FORMAT A28
COLUMN constraint_type FORMAT A4
COLUMN search_condition_vc FORMAT A45

CREATE OR REPLACE VIEW V_Bookings_DETAILS AS
SELECT b.bookingid,
       p.name AS passengername,
       f.flightnumber,
       f.destination,
       b.bookingdate,
       b.fare,
       b.status
FROM   bookings b
JOIN   flights f    ON f.flightid = b.flightid
JOIN   passengers p ON p.passengerid = b.passengerid;

CREATE OR REPLACE VIEW V_Bookings_SUMMARY AS
SELECT f.flightnumber,
       f.destination,
       COUNT(b.bookingid) AS totalbookings,
       NVL(SUM(CASE WHEN b.status = 'CONFIRMED' THEN b.fare END), 0) AS totalrevenue
FROM   flights f
LEFT JOIN bookings b ON b.flightid = f.flightid
GROUP BY f.flightnumber, f.destination;

SELECT * FROM V_Bookings_DETAILS;
SELECT * FROM V_Bookings_SUMMARY;
