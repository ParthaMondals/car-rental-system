-- Find the bookings whose rental period is longer than the average rental period of all bookings of the same car model.

-- # average rental period of all booking of each car
/*
SELECT
    car_id,
    AVG(bookings.return_date - bookings.pickup_date) AS avg_rental_period
FROM
    bookings
GROUP BY
    car_id
ORDER BY
    car_id
*/

SELECT
    bookings.booking_id,
    bookings.car_id,
    bookings.return_date - bookings.pickup_date AS rental_period,
    avg_rental_period,
    bookings.return_date - bookings.pickup_date > avg_rental_period AS is_gt_avg_rental_period
FROM
    bookings
    NATURAL JOIN (
        SELECT -- average rental period of all booking of same car
            car_id,
            AVG(bookings.return_date - bookings.pickup_date) AS avg_rental_period
        FROM
            bookings
        GROUP BY
            car_id
    )