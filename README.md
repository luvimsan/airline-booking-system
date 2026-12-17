# Airline Booking System

An Oracle Database project for a simple airline booking system. It covers users and privileges, schema design, PL/SQL functions and procedures, reporting, views, locking behaviour, and triggers.

The project follows the Database 2 course requirements (parts a–k). `Bookings` is the transaction table.

## Objective

Build and demonstrate an Oracle database where passengers book seats on scheduled flights:

- `Flights` stores each scheduled flight with its price, seat capacity, and departure date/time.
- `Passengers` stores passenger names and phone numbers.
- `Bookings` links a passenger to a flight, copies the fare at booking time, and tracks `CONFIRMED` or `CANCELLED` status.

Cancelled bookings are ignored by the functions and free up their seat. Seat capacity is enforced by the `CREATE_BOOKING` procedure.

## Requirements

- Oracle Database 12c or later. On a multitenant database, connect to a PDB, not `CDB$ROOT`.
- SQL*Plus or SQL Developer.
- DBA access (`SYS` or a PDB admin) for the initial setup.
- Three separate sessions for the blocking demo (part i), and two for the deadlock demo (part j).

## Accounts

The setup scripts create these accounts:

| Account | Password | Role |
| --- | --- | --- |
| `MANAGER_USER` | `Manager_123` | Creates users and manages accounts |
| `USER1` | `User1_123` | Owns all schema objects and data |
| `USER2` | `User2_123` | Inserts bookings, participates in locking demos |

Part c changes `USER2`'s password to `User2_456`. Use the new password for every script after `08_c_manager_alter_user.sql`.

## Running the scripts

Run the files in `sql/` in numeric order. Each file starts with a comment naming the account that should run it. The numbers group the scripts by part, so the order inside a group matters.

| Script | Run as | What it does |
| --- | --- | --- |
| `00_reset.sql` | DBA | Drops the users and role so the project can be rerun from scratch |
| `01_a_dba_manager_setup.sql` | DBA | Creates `MANAGER_ROLE` and `MANAGER_USER`, grants the role |
| `02_a_manager_create_users.sql` | `MANAGER_USER` | Creates `USER1` and `USER2`, grants `USER1` its system privileges |
| `03_b_schemas.sql` | `USER1` | Creates the sequences and tables with keys and constraints |
| `04_b_reference_data.sql` | `USER1` | Loads sample flights and passengers |
| `05_a_user1_grant_privileges.sql` | `USER1` | Grants object privileges to `USER2`, including `GRANT OPTION` |
| `06_a_sys_verify_privileges.sql` | DBA | Verifies system, role, and object privileges in the data dictionary |
| `07_a_user2_insert_bookings.sql` | `USER2` | Inserts the required five bookings |
| `08_c_manager_alter_user.sql` | `MANAGER_USER` | Changes `USER2`'s password, locks/unlocks it, shows the current session |
| `09_d_user1_functions.sql` | `USER1` | Creates and tests the three functions (part d) |
| `10_e_create_booking.sql` | `USER1` | Creates the `CREATE_BOOKING` procedure |
| `11_f_report.sql` | `USER1` | Cursor `FOR` loop report with status labels |
| `12_g_sqlQuery.sql` | `USER1` | Joins flights and bookings for seats sold, seats remaining, and revenue |
| `13_h_views.sql` | `USER1` | Creates and selects from the two views |
| `14_i_blocking_session1_user1.sql` | `USER1` | Blocking demo: updates a booking without committing |
| `15_i_blocking_session2_user2.sql` | `USER2` | Blocking demo: updates the same row and waits |
| `16_i_blocking_session3_manager.sql` | `MANAGER_USER` | Blocking demo: queries `V$SESSION` to identify blocker and waiter |
| `17_j_deadlock_session1_user1.sql` | `USER1` | Deadlock demo: locks a booking row |
| `18_j_deadlock_session2_user2.sql` | `USER2` | Deadlock demo: locks a flight row, then closes the cycle |
| `19_k_user1_create_trigger.sql` | `USER1` | Creates the booking log trigger and shows the log |
| `20_k_user2_test_trigger.sql` | `USER2` | Inserts and updates a booking to populate the log |

`sql/test_part_e.sql` is an optional standalone test for the `CREATE_BOOKING` procedure. It shows one successful call and one failure when the flight is full.

The blocking and deadlock scripts depend on being run in separate sessions at the same time. Follow the step comments inside each file and only move to the next session when told to.

## What each part covers

- **a** — Custom role, manager and users, system privileges, object privileges, `ADMIN OPTION`, `GRANT OPTION`, and data dictionary verification.
- **b** — Schema for `Flights`, `Passengers`, `Bookings`, and `Bookings_LOG` with primary keys, foreign keys, checks, uniqueness, and sample data.
- **c** — `ALTER USER` by the manager and current session details from `V$SESSION`.
- **d** — `avg_fare_by_destination`, `total_fare_by_passenger`, and `most_booked_flight`.
- **e** — `create_booking` validates the flight, passenger, and available seats, raising distinct `-20001` to `-20003` errors.
- **f** — Report block using a cursor `FOR` loop and `IF`/`ELSIF` status labels.
- **g** — Extra join query for seats sold, seats remaining, and revenue per flight.
- **h** — `V_Bookings_DETAILS` and `V_Bookings_SUMMARY`.
- **i** — Row lock blocking on `Bookings`, observed through `V$SESSION`.
- **j** — Deadlock between `Bookings` and `Flights`, ending in `ORA-00060`.
- **k** — `AFTER INSERT OR UPDATE` trigger writing to `Bookings_LOG`.

## Notes

- `00_reset.sql` drops `USER1`, `USER2`, `MANAGER_USER`, and `MANAGER_ROLE`. Run it as DBA only when you want a clean restart.
- The sample data uses December 2026 flight dates. Flight `AB501` has only two seats so the procedure failure can be demonstrated.
- The procedure does not commit. The calling block is responsible for `COMMIT` or `ROLLBACK`.
- Scripts `14`–`18` leave uncommitted transactions open on purpose. Finish each demo with `COMMIT` or `ROLLBACK` so later runs are not blocked.
- Screenshots of expected output are in `docs/images/`.
