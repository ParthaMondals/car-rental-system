-- For each car model, display the total rental revenue earned, showing only the models whose revenue exceeds ₹10,000.
SELECT
    car_id,
    model,
    SUM(amount) AS total_revinue
FROM
    (
        SELECT
            car.car_id,
            car.model,
            bookings.booking_id,
            payment.amount
        FROM
            bookings
            NATURAL JOIN payment
            NATURAL JOIN car
        ORDER BY
            car_id
    ) AS f
GROUP BY
    (car_id, model, amount)
HAVING
    amount > 10000