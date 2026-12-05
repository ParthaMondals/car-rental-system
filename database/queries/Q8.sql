-- Display the rental revenue for each month together with the cumulative revenue up to that month.
SELECT
    DATE_TRUNC('month', booking_date) AS MONTH,
    SUM(amount) AS revinue
FROM
    (
        SELECT
            car.car_id,
            car.model,
            bookings.booking_id,
            payment.amount,
            bookings.booking_date
        FROM
            bookings
            NATURAL JOIN payment
            NATURAL JOIN car
        ORDER BY
            car_id
    ) AS t1
GROUP BY
    (MONTH)