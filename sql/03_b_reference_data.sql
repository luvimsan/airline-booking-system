-- by user1
INSERT INTO flights (flightnumber, destination, price, seatcapacity, flightdate)
VALUES ('AB101', 'Cairo',    450.00, 150, TO_DATE('2026-12-20 08:30','YYYY-MM-DD HH24:MI'));
INSERT INTO flights (flightnumber, destination, price, seatcapacity, flightdate)
VALUES ('AB102', 'Cairo',    480.00, 150, TO_DATE('2026-12-27 14:00','YYYY-MM-DD HH24:MI'));
INSERT INTO flights (flightnumber, destination, price, seatcapacity, flightdate)
VALUES ('AB201', 'London',   390.00, 120, TO_DATE('2026-12-22 10:15','YYYY-MM-DD HH24:MI'));
INSERT INTO flights (flightnumber, destination, price, seatcapacity, flightdate)
VALUES ('AB301', 'Dubai',    720.50, 200, TO_DATE('2026-12-25 23:45','YYYY-MM-DD HH24:MI'));
INSERT INTO flights (flightnumber, destination, price, seatcapacity, flightdate)
VALUES ('AB401', 'New York', 980.00, 180, TO_DATE('2026-12-30 06:00','YYYY-MM-DD HH24:MI'));
INSERT INTO flights (flightnumber, destination, price, seatcapacity, flightdate)
VALUES ('AB501', 'Rome',     310.00, 2,   TO_DATE('2026-12-28 09:00','YYYY-MM-DD HH24:MI'));

INSERT INTO passengers (name, phone) VALUES ('Loay Fawzy', '0501111111');
INSERT INTO passengers (name, phone) VALUES ('Omar Amin', '0502222222');
INSERT INTO passengers (name, phone) VALUES ('Luke Smith', '0503333333');
INSERT INTO passengers (name, phone) VALUES ('Alexey Kutepov', '0504444444');
INSERT INTO passengers (name, phone) VALUES ('Hussien Nasser', '0505555555');
INSERT INTO passengers (name, phone) VALUES ('Linus Torvalds', '0506666666');

COMMIT;
