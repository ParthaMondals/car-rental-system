-- List the cars that are available for the whole period between two given dates, that is, cars with no booking that overlaps that period.
--
-- select * from bookings where( pickup_date > '2026-12-10' and return_date < '2026-12-25')
--
SELECT
    *
FROM
    (
        SELECT
            bookings.car_id
        FROM
            bookings
        WHERE
            (
                pickup_date > '2026-12-10'
                AND return_date < '2026-12-25'
            )
    ) AS f
    NATURAL JOIN car
WHERE
    car.availability_status = 'Available'
SELECT
    c.customer_id,
    c.name,
    COUNT(*) AS booking_count
FROM
    customer c
    FULL OUTER JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY
    c.customer_id
ORDER BY
    c.customer_id
