-- Query 7. Display the rental revenue for each month together with the cumulative revenue up to that month.
SELECT
    MONTH,
    rental_revenue,
    sum(rental_revenue) OVER (
        ORDER BY
            MONTH
    ) AS cumulative_revenue
FROM
    (
        SELECT
            EXTRACT(
                MONTH
                FROM
                    (b.booking_date)
            ) AS MONTH,
            sum(p.amount) AS rental_revenue
        FROM
            bookings b
            NATURAL JOIN payment p
        GROUP BY
            EXTRACT(
                MONTH
                FROM
                    (b.booking_date)
            )
    )
