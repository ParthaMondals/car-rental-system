-- List every customer with the number of bookings they have made, including customers who have never made a booking.
-- use case ..........
SELECT
    customer_id,
    customer.name,
    COUNT(*) AS booking_count
FROM
    bookings
    NATURAL JOIN customer
GROUP BY
    (customer_id, name)
ORDER BY
    customer_id
    -- UNION
    -- SELECT customer_id,
    --     customer.name,
    --     0 AS booking_count
    -- FROM customer
    -- GROUP BY (customer_id, name)
    -- ORDER BY customer_id
