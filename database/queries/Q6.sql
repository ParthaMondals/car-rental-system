-- Query 6: Display the three most frequently booked car models in each month.
SELECT
	*
FROM
	(
		SELECT
			EXTRACT(
				MONTH
				FROM
					B.BOOKING_DATE
			) AS MONTH,
			M.MODEL,
			COUNT(*) AS FREQUENCY,
			RANK() OVER (
				PARTITION BY
					EXTRACT(
						MONTH
						FROM
							B.BOOKING_DATE
					)
				ORDER BY
					COUNT(*) DESC
			) AS RANK_NO
		FROM
			BOOKINGS B
			NATURAL JOIN CAR C
			NATURAL JOIN CAR_MODEL M
		GROUP BY
			M.MODEL,
			EXTRACT(
				MONTH
				FROM
					B.BOOKING_DATE
			)
	)
WHERE
	RANK_NO <= 3
ORDER BY
	MONTH DESC,
	RANK_NO
