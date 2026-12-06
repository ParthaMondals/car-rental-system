-- List the cars that are available for the whole period between two given dates, that is, cars with no booking that overlaps that period.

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
