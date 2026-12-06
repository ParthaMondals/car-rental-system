-- List the customers whose total payments exceed the average total payment per customer.
/*
-- average total payment per customer.
SELECT
    customer_id, 
    AVG(payment.amount)
FROM bookings NATURAL JOIN payment
GROUP BY
    bookings.customer_id
ORDER BY
    bookings.customer_id
*/
/*
-- sum of total payment per customer.
SELECT
    customer_id,
    SUM(payment.amount)
FROM
    bookings
    NATURAL JOIN payment
GROUP BY
    bookings.customer_id
ORDER BY
    bookings.customer_id
*/

-- total payments exceed the average total payment
SELECT
    customer_id,
    name,
    avg_payment,
    total_payment
FROM
    customer
    NATURAL JOIN (
        SELECT
            customer_id,
            AVG(payment.amount) AS avg_payment
        FROM
            bookings
            NATURAL JOIN payment
        GROUP BY
            bookings.customer_id
        ORDER BY
            bookings.customer_id
    )
    NATURAL JOIN (
        SELECT
            customer_id,
            SUM(payment.amount) AS total_payment
        FROM
            bookings
            NATURAL JOIN payment
        GROUP BY
            bookings.customer_id
        ORDER BY
            bookings.customer_id
    )