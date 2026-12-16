-- by user1
create sequence if not exists flights_seq      start with 1 increment by 1 nocache;
create sequence if not exists passengers_seq   start with 1 increment by 1 nocache;
create sequence if not exists bookings_seq     start with 1 increment by 1 nocache;
create sequence if not exists bookings_log_seq start with 1 increment by 1 nocache;

-- flights
create table if not exists flights (
    flightid     NUMBER        DEFAULT flights_seq.NEXTVAL PRIMARY KEY,
    flightnumber VARCHAR2(10)  NOT NULL,
    destination  VARCHAR2(50)  NOT NULL,
    price        NUMBER(10,2)  NOT NULL CHECK (price > 0),
    seatcapacity NUMBER        NOT NULL CHECK (seatcapacity > 0),
    flightdate   DATE          NOT NULL,
    CONSTRAINT uq_flights_number_date UNIQUE (flightnumber, flightdate)
);

create table if not exists passengers (
    passengerid NUMBER        DEFAULT passengers_seq.NEXTVAL PRIMARY KEY,
    name        VARCHAR2(100) NOT NULL,
    phone       VARCHAR2(20)  NOT NULL UNIQUE
);

create table if not exists bookings (
    bookingid   NUMBER       DEFAULT bookings_seq.NEXTVAL PRIMARY KEY,
    flightid    NUMBER       NOT NULL,
    passengerid NUMBER       NOT NULL,
    bookingdate DATE         DEFAULT SYSDATE NOT NULL,
    fare        NUMBER(10,2) NOT NULL CHECK (fare > 0),
    status      VARCHAR2(10) DEFAULT 'CONFIRMED' NOT NULL,
    CONSTRAINT fk_bookings_flight    FOREIGN KEY (flightid)    REFERENCES flights (flightid),
    CONSTRAINT fk_bookings_passenger FOREIGN KEY (passengerid) REFERENCES passengers (passengerid),
    CONSTRAINT ck_bookings_status    CHECK (status IN ('CONFIRMED','CANCELLED'))
);

create table if not exists bookings_log (
    logid      NUMBER    DEFAULT bookings_log_seq.NEXTVAL PRIMARY KEY,
    bookingid  NUMBER    NOT NULL,
    actiontype VARCHAR2(10) NOT NULL CHECK (actiontype IN ('INSERT','UPDATE')),
    actiontime TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL
);
