-- Find the bookings whose rental period is longer than the average rental period of all bookings of the same car model.
SELECT
    bookings.booking_id,
    bookings.car_id,
    bookings.return_date - bookings.pickup_date AS rental_period
FROM
    bookings
WHERE
    bookings.return_date - bookings.pickup_date >= (
        SELECT
            AVG(bookings.return_date - bookings.pickup_date)
        FROM
            (
                SELECT
                    booking_id,
                    car_id,
                    model
                FROM
                    car_model
                    NATURAL JOIN car
                    NATURAL JOIN bookings
            ) AS f
    )
    -- SELECT booking_id,car_id,model
    -- FROM car_model
    -- NATURAL JOIN car
    -- NATURAL JOIN bookings
    -- GROUP BY model