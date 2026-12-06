-- calculate per model average booking amount 

/*
-- avg booking amount per car
SELECT
    car_id,
    AVG(payment.amount) avg_amount
FROM
    bookings
    NATURAL JOIN payment
GROUP BY
    car_id
ORDER BY
    car_id
*/

-- avg per model 
SELECT
    car.model,
    AVG(avg_amount)
FROM
    car
    NATURAL JOIN (
        SELECT
            car_id,
            AVG(payment.amount) avg_amount
        FROM
            bookings
            NATURAL JOIN payment
        GROUP BY
            car_id
        ORDER BY
            car_id
    )
GROUP BY
    car.model