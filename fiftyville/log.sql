-- Keep a log of any SQL queries you execute as you solve the mystery.
SELECT description, id
FROM crime_scene_reports
WHERE day = 28 AND month = 7 AND year = 2024;

ID = 295
TIME = 10:15 AM
PLACE = Humphery Street bakery

SELECT *
FROM bakery_security_logs
WHERE day = 28 AND month = 7 AND year = 2024 AND hour = 10 AND minute > 15 AND minute < 25;

SELECT *
FROM interviews
WHERE id = 161 OR id = 162 OR id = 163;

SELECT *
FROM phone_calls
WHERE day = 28 AND month = 7 AND year = 2024 AND duration < 60;


SELECT *
FROM atm_transactions
WHERE day = 28 AND month = 7 AND year = 2024 AND atm_location = 'Leggett Street' AND transaction_type = withdraw;

SELECT name
FROM people
WHERE phone_number IN (
    SELECT caller
    FROM phone_calls
    WHERE day = 28 AND month = 7 AND year = 2024 AND duration < 60
)
INTERSECT
SELECT name
FROM people
WHERE license_plate IN (
    SELECT license_plate
    FROM bakery_security_logs
    WHERE day = 28 AND month = 7 AND year = 2024 AND hour = 10 AND minute > 15 AND minute < 25
)
INTERSECT
SELECT name
FROM people
WHERE id IN (
    SELECT person_id
    FROM bank_accounts
    WHERE account_number in (
        SELECT account_number
        FROM atm_transactions
        WHERE day = 28 AND month = 7 AND year = 2024 AND atm_location = 'Leggett Street' AND transaction_type = 'withdraw'
    )
);


SELECT *
FROM flights
WHERE origin_airport_id = 8 AND day = 29 AND month = 7 AND year = 2024;

SELECT name, passport_number
FROM people
WHERE name IN (
    SELECT name
FROM people
WHERE phone_number IN (
    SELECT caller
    FROM phone_calls
    WHERE day = 28 AND month = 7 AND year = 2024 AND duration < 60
)
INTERSECT
SELECT name
FROM people
WHERE license_plate IN (
    SELECT license_plate
    FROM bakery_security_logs
    WHERE day = 28 AND month = 7 AND year = 2024 AND hour = 10 AND minute > 15 AND minute < 25
)
INTERSECT
SELECT name
FROM people
WHERE id IN (
    SELECT person_id
    FROM bank_accounts
    WHERE account_number in (
        SELECT account_number
        FROM atm_transactions
        WHERE day = 28 AND month = 7 AND year = 2024 AND atm_location = 'Leggett Street' AND transaction_type = 'withdraw'
    )
)
);

SELECT *
FROM passengers
WHERE flight_id = 36 AND passport_number IN (
    SELECT passport_number
FROM people
WHERE name IN (
    SELECT name
FROM people
WHERE phone_number IN (
    SELECT caller
    FROM phone_calls
    WHERE day = 28 AND month = 7 AND year = 2024 AND duration < 60
)
INTERSECT
SELECT name
FROM people
WHERE license_plate IN (
    SELECT license_plate
    FROM bakery_security_logs
    WHERE day = 28 AND month = 7 AND year = 2024 AND hour = 10 AND minute > 15 AND minute < 25
)
INTERSECT
SELECT name
FROM people
WHERE id IN (
    SELECT person_id
    FROM bank_accounts
    WHERE account_number in (
        SELECT account_number
        FROM atm_transactions
        WHERE day = 28 AND month = 7 AND year = 2024 AND atm_location = 'Leggett Street' AND transaction_type = 'withdraw'
    )
)
)
);

SELECT name
FROM people
WHERE phone_number = '(375) 555-8161';
