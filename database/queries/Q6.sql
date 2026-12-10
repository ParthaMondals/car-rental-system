-- Query 6: Display the three most frequently booked car models in each month.
SELECT
    EXTRACT(
        MONTH
        FROM
            b.booking_date
    ) AS MONTH,
    m.model,
    count(*)
FROM
    bookings b
    NATURAL JOIN car c
    NATURAL JOIN car_model m
GROUP BY
    m.model,
    EXTRACT(
        MONTH
        FROM
            b.booking_date
    )
ORDER BY
    MONTH DESC
