--List the customers who have rented cars of every fuel type available in the fleet.
SELECT
    c.name,
    fuel_type
FROM
    car_model
    NATURAL JOIN car
    NATURAL JOIN bookings b
    NATURAL JOIN customer c
WHERE
    car_model.fuel_type = 'Electric'
    OR car_model.fuel_type = 'Petrol'
    OR car_model.fuel_type = 'Diesel'
    -- us case