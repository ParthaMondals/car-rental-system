-- Active: 1797341020078@@1localhost@5432
--Display the details of every booking made in the current month, showing the customer's name, the car's registration number and model, and the pickup and return dates.
SELECT
    customer.name,
    car.registration_no,
    car.model,
    bookings.booking_date,
    bookings.pickup_date,
    bookings.return_date
FROM
    customer
    NATURAL JOIN car
    NATURAL JOIN bookings
WHERE
    EXTRACT(
        MONTH
        FROM
            (bookings.booking_date)
    ) = EXTRACT(
        MONTH
        FROM
            CURRENT_TIMESTAMP
    )
    -- WHERE bookings.booking_date <= NOW()
    --     AND bookings.booking_date >= TIMESTAMP '2026-12-01'