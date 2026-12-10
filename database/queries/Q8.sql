-- Query 8. List the customers who have rented cars of every fuel type available in the fleet.
SELECT
    cs.name,
    count(DISTINCT m.fuel_type)
FROM
    bookings b
    NATURAL JOIN car c
    NATURAL JOIN car_model m
    NATURAL JOIN customer cs
GROUP BY
    cs.name
HAVING
    count(DISTINCT m.fuel_type) = 3
