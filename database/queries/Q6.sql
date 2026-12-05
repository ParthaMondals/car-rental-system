-- calculate per model average booking amount 
SELECT
    car_id,
    model,
    AVG(bookings.return_date - bookings.pickup_date)
FROM
    (
        SELECT
            car_id,
            AVG(bookings.return_date - bookings.pickup_date)
        FROM
            bookings
        GROUP BY
            car_id
        ORDER BY
            car_id
    ) AS f
    NATURAL JOIN car
    NATURAL JOIN bookings
    -- group by model