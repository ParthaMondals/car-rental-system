-- List the customers whose total payments exceed the average total payment per customer.
--avg total payment per customer
SELECT
    *
FROM
    customer
WHERE
    Avg(amount) > (
        SELECT
            AVG(total_payment) AS average_of_total_payment
        FROM
            (
                SELECT
                    customer_id,
                    SUM(amount) AS total_payment
                FROM
                    payment
                    NATURAL JOIN bookings
                GROUP BY
                    customer_id
                ORDER BY
                    customer_id
            ) AS f
    )
