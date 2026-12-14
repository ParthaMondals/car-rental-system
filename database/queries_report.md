# SQL Questions, Queries, and Outputs

This report is rebuilt from the output of [queries/run_quries_store_output.sh](queries/run_quries_store_output.sh). SQL and outputs below reflect the queries as they were run in that file.

### Q1: Display the details of every booking made in the current month, showing the customer's name, the car's registration number and model, and the pickup and return dates

#### SQL

```sql
--Display the details of every booking made in the current month, showing the customer's name, the car's registration number and model, and the pickup and return dates.
SELECT
    customer.name,
    car.registration_no,
    car.model,
    bookings.booking_date,
    bookings.pickup_date,
    bookings.return_date
FROM
    customer
    NATURAL JOIN car
    NATURAL JOIN bookings
WHERE
    EXTRACT(
        MONTH
        FROM
            (bookings.booking_date)
    ) = EXTRACT(
        MONTH
        FROM
            CURRENT_TIMESTAMP
    )
    -- WHERE bookings.booking_date <= NOW()
    --     AND bookings.booking_date >= TIMESTAMP '2026-12-01'
```

#### Output

```text
name        | registration_no |            model            |    booking_date     |     pickup_date     |     return_date     
-------------------+-----------------+-----------------------------+---------------------+---------------------+---------------------
 Aditi Verma       | WB02AP4512      | Maruti Suzuki Swift Dzire   | 2026-12-01 08:00:00 | 2026-12-01 12:00:00 | 2026-12-01 19:00:00
 Arijit Sen        | WB02AP4512      | Maruti Suzuki Swift Dzire   | 2026-12-01 09:00:00 | 2026-12-09 08:00:00 | 2026-12-12 08:00:00
 Vikram Kapoor     | MH01DE7890      | Hyundai Creta               | 2026-12-01 09:00:00 | 2026-12-02 08:00:00 | 2026-12-05 08:00:00
 Ritwick Ghosh     | MH01DE7890      | Hyundai Creta               | 2026-12-03 11:00:00 | 2026-12-08 08:00:00 | 2026-12-11 08:00:00
 Sneha Malhotra    | DL01CA3421      | Toyota Innova Crysta        | 2026-12-02 08:30:00 | 2026-12-02 12:00:00 | 2026-12-04 12:00:00
 Arjun Nair        | WB06K9123       | Maruti Suzuki Swift Dzire   | 2026-12-02 09:30:00 | 2026-12-03 08:00:00 | 2026-12-07 08:00:00
 Sohini Chatterjee | WB06K9123       | Maruti Suzuki Swift Dzire   | 2026-12-02 10:00:00 | 2026-12-15 08:00:00 | 2026-12-17 08:00:00
 Pooja Menon       | MH02FR6543      | Hyundai Creta               | 2026-12-03 08:00:00 | 2026-12-03 10:00:00 | 2026-12-08 10:00:00
 Sourav Banerjee   | MH01EE0007      | BMW 3 Series Gran Limousine | 2026-12-05 11:00:00 | 2026-12-10 08:00:00 | 2026-12-15 08:00:00
 Riya Sen          | WB04H2310       | Maruti 800                  | 2026-12-06 09:00:00 | 2026-12-12 08:00:00 | 2026-12-18 08:00:00
 Sohini Chatterjee | WB08M7741       | Maruti Suzuki Wagon R       | 2026-12-07 10:00:00 | 2026-12-20 08:00:00 | 2026-12-20 12:00:00
 Ritwick Ghosh     | MH03CP8812      | Hyundai Grand i10 Nios      | 2026-12-08 09:00:00 | 2026-12-25 08:00:00 | 2026-12-25 13:00:00
 Priyanka Dutta    | DL03CB5590      | Tata Nexon EV               | 2026-12-04 12:00:00 | 2026-12-22 08:00:00 | 2026-12-26 08:00:00
 Arijit Sen        | DL03CB5590      | Tata Nexon EV               | 2026-12-09 12:00:00 | 2027-01-04 08:00:00 | 2027-01-09 08:00:00
(14 rows)
```

### Q2: List the cars that are available for the whole period between two given dates, that is, cars with no booking that overlaps that period

#### SQL

```sql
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
```

#### Output

```text
car_id | registration_no |            model            | availability_status | owner_id 
--------+-----------------+-----------------------------+---------------------+----------
      6 | MH01EE0007      | BMW 3 Series Gran Limousine | Available           |        6
      7 | WB04H2310       | Maruti 800                  | Available           |        3
      8 | WB08M7741       | Maruti Suzuki Wagon R       | Available           |        4
      4 | WB06K9123       | Maruti Suzuki Swift Dzire   | Available           |        2
(4 rows)
```

### Q3: List every customer with the number of bookings they have made, including customers who have never made a booking

#### SQL

```sql
-- Query 3: List every customer with the number of bookings they have made, including customers who have never made a booking.
SELECT
    c.customer_id,
    c.name,
    count(b.booking_id)
FROM
    customer c
    LEFT JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY
    c.customer_id,
    b.customer_id
ORDER BY
    c.customer_id
```

#### Output

```text
customer_id |       name        | count 
-------------+-------------------+-------
           1 | Arijit Sen        |     5
           2 | Sohini Chatterjee |     4
           3 | Ritwick Ghosh     |     4
           4 | Priyanka Dutta    |     3
           5 | Anirban Mukherjee |     2
           6 | Madhurima Roy     |     2
           7 | Rahul Mehta       |     2
           8 | Neha Sharma       |     2
           9 | Karan Desai       |     2
          10 | Aditi Verma       |     2
          11 | Vikram Kapoor     |     2
          12 | Sneha Malhotra    |     2
          13 | Arjun Nair        |     2
          14 | Pooja Menon       |     2
          15 | Sourav Banerjee   |     2
          16 | Riya Sen          |     2
          17 | Abhishek Das      |     0
          18 | Ananya Roy        |     0
          19 | Rohan Gupta       |     0
          20 | Ishita Bose       |     0
(20 rows)
```

### Q4: For each car model, display the total rental revenue earned, showing only the models whose revenue exceeds ₹10,000

#### SQL

```sql
-- Query 4: For each car model, display the total rental revenue earned, showing only the models whose revenue exceeds ₹10,000.
SELECT
    m.model,
    sum(p.amount) AS revenue
FROM
    bookings b
    NATURAL JOIN car c
    NATURAL JOIN car_model m
    NATURAL JOIN payment p
GROUP BY
    m.model
HAVING
    sum(p.amount) > 10000


-- For each car "model" or by model it means each different car.
/*
SELECT
    car_id,
    model,
    SUM(amount) AS total_revinue
FROM
    (
        SELECT
            car.car_id,
            car.model,
            bookings.booking_id,
            payment.amount
        FROM
            bookings
            NATURAL JOIN payment
            NATURAL JOIN car
        ORDER BY
            car_id
    ) AS f
GROUP BY
    (car_id, model, amount)
HAVING
    amount > 10000
*/
```

#### Output

```text
model            |  revenue  
-----------------------------+-----------
 Hyundai Creta               | 370840.00
 Tata Nexon EV               | 239760.00
 Maruti 800                  |  72000.00
 BMW 3 Series Gran Limousine | 117550.00
 Maruti Suzuki Wagon R       |  54040.00
 Hyundai Grand i10 Nios      |  38380.00
 Tata Punch                  |  29760.00
 Toyota Innova Crysta        |  70080.00
 Maruti Suzuki Swift Dzire   | 289720.00
 Honda City                  |  34680.00
(10 rows)
```

### Q5: Find the bookings whose rental period is longer than the average rental period of all bookings of the same car model

#### SQL

```sql
-- Query 5: -- Find the bookings whose rental period is longer than the average rental period of all bookings of the same car model.

SELECT
    bookings.booking_id,
    bookings.car_id,
    bookings.return_date - bookings.pickup_date AS rental_period,
    avg_rental_period,
    bookings.return_date - bookings.pickup_date > avg_rental_period AS is_gt_avg_rental_period
FROM
    bookings
    NATURAL JOIN (
        SELECT -- average rental period of all booking of same car
            car_id,
            AVG(bookings.return_date - bookings.pickup_date) AS avg_rental_period
        FROM
            bookings
        GROUP BY
            car_id
    )
```

#### Output

```text
booking_id | car_id | rental_period | avg_rental_period | is_gt_avg_rental_period 
------------+--------+---------------+-------------------+-------------------------
          1 |      1 | 06:00:00      | 14:08:34.285715   | f
          2 |      2 | 6 days        | 2 days 12:00:00   | t
          3 |      3 | 2 days        | 2 days            | f
          4 |      4 | 5 days        | 2 days 20:00:00   | t
          5 |      5 | 10:00:00      | 2 days 08:30:00   | f
          6 |      6 | 05:00:00      | 2 days 14:30:00   | f
          7 |      7 | 4 days        | 5 days            | f
          8 |      8 | 4 days        | 2 days 02:00:00   | t
          9 |      9 | 4 days        | 2 days 02:30:00   | t
         10 |     10 | 6 days        | 3 days 20:30:00   | t
         11 |      1 | 07:00:00      | 14:08:34.285715   | f
         12 |      2 | 3 days        | 2 days 12:00:00   | t
         13 |      3 | 2 days        | 2 days            | f
         14 |      4 | 4 days        | 2 days 20:00:00   | t
         15 |      5 | 5 days        | 2 days 08:30:00   | t
         16 |      6 | 5 days        | 2 days 14:30:00   | t
         17 |      7 | 6 days        | 5 days            | t
         18 |      8 | 04:00:00      | 2 days 02:00:00   | f
         19 |      9 | 05:00:00      | 2 days 02:30:00   | f
         20 |     10 | 5 days        | 3 days 20:30:00   | t
         21 |      1 | 04:00:00      | 14:08:34.285715   | f
         22 |      2 | 2 days        | 2 days 12:00:00   | f
         23 |     10 | 10:00:00      | 3 days 20:30:00   | f
         24 |     11 | 2 days        | 1 day 03:00:00    | t
         25 |      1 | 02:00:00      | 14:08:34.285715   | f
         26 |      4 | 2 days        | 2 days 20:00:00   | f
         27 |      1 | 04:00:00      | 14:08:34.285715   | f
         28 |      4 | 2 days        | 2 days 20:00:00   | f
         29 |      2 | 12:00:00      | 2 days 12:00:00   | f
         30 |      5 | 2 days        | 2 days 08:30:00   | f
         31 |     11 | 06:00:00      | 1 day 03:00:00    | f
         32 |     12 | 2 days        | 2 days            | f
         33 |      1 | 04:00:00      | 14:08:34.285715   | f
         34 |      4 | 2 days        | 2 days 20:00:00   | f
         35 |      2 | 12:00:00      | 2 days 12:00:00   | f
         36 |      5 | 2 days        | 2 days 08:30:00   | f
         37 |      1 | 3 days        | 14:08:34.285715   | t
         38 |      4 | 2 days        | 2 days 20:00:00   | f
         39 |      2 | 3 days        | 2 days 12:00:00   | t
         40 |     10 | 4 days        | 3 days 20:30:00   | t
(40 rows)
```

### Q6: Display the three most frequently booked car models in each month

#### SQL

```sql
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

```

#### Output

```text
 month |            model            | frequency | rank_no 
-------+-----------------------------+-----------+---------
    12 | Maruti Suzuki Swift Dzire   |         4 |       1
    12 | Hyundai Creta               |         3 |       2
    12 | Tata Nexon EV               |         2 |       3
    11 | Hyundai Creta               |         2 |       1
    11 | Maruti Suzuki Swift Dzire   |         2 |       1
    11 | Maruti Suzuki Wagon R       |         1 |       3
    11 | Maruti 800                  |         1 |       3
    11 | Hyundai Grand i10 Nios      |         1 |       3
    11 | Tata Nexon EV               |         1 |       3
    10 | Maruti Suzuki Swift Dzire   |         3 |       1
    10 | Hyundai Creta               |         3 |       1
    10 | BMW 3 Series Gran Limousine |         1 |       3
    10 | Tata Punch                  |         1 |       3
    10 | Toyota Innova Crysta        |         1 |       3
    10 | Honda City                  |         1 |       3
     9 | Maruti Suzuki Swift Dzire   |         4 |       1
     9 | Hyundai Creta               |         2 |       2
     9 | Tata Nexon EV               |         1 |       3
     9 | Honda City                  |         1 |       3
(19 rows)
```

### Q7: Display the rental revenue for each month together with the cumulative revenue up to that month

#### SQL

```sql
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
```

#### Output

```text
month | rental_revenue | cumulative_revenue 
-------+----------------+--------------------
     9 |      188620.00 |          188620.00
    10 |      227310.00 |          415930.00
    11 |      287980.00 |          703910.00
    12 |      612900.00 |         1316810.00
(4 rows)
```

### Q8: List the customers who have rented cars of every fuel type available in the fleet

#### SQL

```sql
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
```

#### Output

```text
name      | count 
---------------+-------
 Arijit Sen    |     3
 Ritwick Ghosh |     3
(2 rows)
```

### Q9: List the customers whose total payments exceed the average total payment per customer

#### SQL

```sql
-- Query 9: List the customers whose total payments exceed the average total payment per customer.
SELECT
    c.customer_id,
    c.name,
    sum(p.amount) AS total_payment
FROM
    bookings b
    NATURAL JOIN customer c
    NATURAL JOIN payment p
GROUP BY
    c.customer_id
HAVING
    sum(p.amount) > (
        SELECT
            avg(total_payment)
        FROM
            (
                SELECT
                    c.customer_id,
                    sum(p.amount) AS total_payment
                FROM
                    bookings b
                    NATURAL JOIN customer c
                    NATURAL JOIN payment p
                GROUP BY
                    c.customer_id
                ORDER BY
                    c.customer_id
            )
    )
ORDER BY
    c.customer_id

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
/*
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

*/
```

#### Output

```text
customer_id |       name        | total_payment 
-------------+-------------------+---------------
           1 | Arijit Sen        |     119470.00
           2 | Sohini Chatterjee |     149080.00
           3 | Ritwick Ghosh     |      86620.00
           4 | Priyanka Dutta    |     162720.00
           9 | Karan Desai       |     100920.00
          14 | Pooja Menon       |      97780.00
          15 | Sourav Banerjee   |     119500.00
(7 rows)
```

### Q10: Find the bookings whose recorded payment does not match the charge calculated from the number of rental days and the car's daily rate

#### SQL

```sql
-- No executable SQL was captured for this query.
```

#### Output

```text
(No output was captured for this query.)
```
