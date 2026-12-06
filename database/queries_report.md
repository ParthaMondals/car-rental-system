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
```

#### Output

```text
customer_id |       name        | booking_count 
-------------+-------------------+---------------
           1 | Arijit Sen        |             5
           2 | Sohini Chatterjee |             4
           3 | Ritwick Ghosh     |             4
           4 | Priyanka Dutta    |             3
           5 | Anirban Mukherjee |             2
           6 | Madhurima Roy     |             2
           7 | Rahul Mehta       |             2
           8 | Neha Sharma       |             2
           9 | Karan Desai       |             2
          10 | Aditi Verma       |             2
          11 | Vikram Kapoor     |             2
          12 | Sneha Malhotra    |             2
          13 | Arjun Nair        |             2
          14 | Pooja Menon       |             2
          15 | Sourav Banerjee   |             2
          16 | Riya Sen          |             2
(16 rows)
```

### Q4: For each car model, display the total rental revenue earned, showing only the models whose revenue exceeds ₹10,000

#### SQL

```sql
-- For each car model, display the total rental revenue earned, showing only the models whose revenue exceeds ₹10,000.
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
```

#### Output

```text
car_id |            model            | total_revinue 
--------+-----------------------------+---------------
      7 | Maruti 800                  |      43200.00
     10 | Tata Nexon EV               |      94320.00
      8 | Maruti Suzuki Wagon R       |      51840.00
      3 | Toyota Innova Crysta        |      40320.00
      2 | Hyundai Creta               |      56160.00
      4 | Maruti Suzuki Swift Dzire   |      30720.00
      4 | Maruti Suzuki Swift Dzire   |      31680.00
      5 | Hyundai Creta               |      36480.00
      6 | BMW 3 Series Gran Limousine |     112800.00
      5 | Hyundai Creta               |      37440.00
     12 | Tata Punch                  |      29760.00
     11 | Honda City                  |      31680.00
      2 | Hyundai Creta               |      39600.00
     10 | Tata Nexon EV               |      79200.00
      4 | Maruti Suzuki Swift Dzire   |      28560.00
      4 | Maruti Suzuki Swift Dzire   |      69600.00
      2 | Hyundai Creta               |      79200.00
      5 | Hyundai Creta               |      66100.00
      9 | Hyundai Grand i10 Nios      |      36480.00
      7 | Maruti 800                  |      28800.00
      2 | Hyundai Creta               |      36960.00
      3 | Toyota Innova Crysta        |      29760.00
      1 | Maruti Suzuki Swift Dzire   |      30240.00
      4 | Maruti Suzuki Swift Dzire   |      29760.00
     10 | Tata Nexon EV               |      61440.00
      4 | Maruti Suzuki Swift Dzire   |      56640.00
(26 rows)
```

### Q5: Find the bookings whose rental period is longer than the average rental period of all bookings of the same car model

#### SQL

```sql
-- Find the bookings whose rental period is longer than the average rental period of all bookings of the same car model.

-- # average rental period of all booking of each car
/*
SELECT
    car_id,
    AVG(bookings.return_date - bookings.pickup_date) AS avg_rental_period
FROM
    bookings
GROUP BY
    car_id
ORDER BY
    car_id
*/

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

### Q6: calculate per model average booking amount

#### SQL

```sql
-- calculate per model average booking amount 

/*
-- avg booking amount per car
SELECT
    car_id,
    AVG(payment.amount) avg_amount
FROM
    bookings
    NATURAL JOIN payment
GROUP BY
    car_id
ORDER BY
    car_id
*/

-- avg per model 
SELECT
    car.model,
    AVG(avg_amount)
FROM
    car
    NATURAL JOIN (
        SELECT
            car_id,
            AVG(payment.amount) avg_amount
        FROM
            bookings
            NATURAL JOIN payment
        GROUP BY
            car_id
        ORDER BY
            car_id
    )
GROUP BY
    car.model
```

#### Output

```text
model            |          avg           
-----------------------------+------------------------
 Hyundai Grand i10 Nios      | 19190.0000000000000000
 Tata Punch                  |     29760.000000000000
 Hyundai Creta               |     36970.833333333334
 Tata Nexon EV               |     59940.000000000000
 Maruti 800                  |     36000.000000000000
 Toyota Innova Crysta        |     35040.000000000000
 Maruti Suzuki Swift Dzire   | 23634.2857142857142857
 Honda City                  | 17340.0000000000000000
 BMW 3 Series Gran Limousine |     58775.000000000000
 Maruti Suzuki Wagon R       |     27020.000000000000
(10 rows)
```

### Q7: Display the three most frequently booked car models in each month

#### SQL

```sql
--Display the three most frequently booked car models in each month.
SELECT
    DATE_TRUNC('month', booking_date) AS MONTH,
    COUNT(*) AS total_booking
FROM
    bookings -- inside car extraction
    NATURAL JOIN car
GROUP BY
    MONTH
```

#### Output

```text
month        | total_booking 
---------------------+---------------
 2026-11-01 00:00:00 |             8
 2026-09-01 00:00:00 |             8
 2026-10-01 00:00:00 |            10
 2026-12-01 00:00:00 |            14
(4 rows)
```

### Q8: Display the rental revenue for each month together with the cumulative revenue up to that month

#### SQL

```sql
-- Display the rental revenue for each month together with the cumulative revenue up to that month.
SELECT
    DATE_TRUNC('month', booking_date) AS MONTH,
    SUM(amount) AS revinue
FROM
    (
        SELECT
            car.car_id,
            car.model,
            bookings.booking_id,
            payment.amount,
            bookings.booking_date
        FROM
            bookings
            NATURAL JOIN payment
            NATURAL JOIN car
        ORDER BY
            car_id
    ) AS t1
GROUP BY
    (MONTH)
```

#### Output

```text
month        |  revinue  
---------------------+-----------
 2026-11-01 00:00:00 | 287980.00
 2026-09-01 00:00:00 | 188620.00
 2026-10-01 00:00:00 | 227310.00
 2026-12-01 00:00:00 | 612900.00
(4 rows)
```

### Q9: List the customers who have rented cars of every fuel type available in the fleet

#### SQL

```sql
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
```

#### Output

```text
name        | fuel_type 
-------------------+-----------
 Arijit Sen        | Petrol
 Sohini Chatterjee | Diesel
 Ritwick Ghosh     | Diesel
 Priyanka Dutta    | Petrol
 Anirban Mukherjee | Diesel
 Arijit Sen        | Diesel
 Madhurima Roy     | Petrol
 Rahul Mehta       | Petrol
 Neha Sharma       | Petrol
 Karan Desai       | Electric
 Aditi Verma       | Petrol
 Vikram Kapoor     | Diesel
 Sneha Malhotra    | Diesel
 Arjun Nair        | Petrol
 Pooja Menon       | Diesel
 Sourav Banerjee   | Diesel
 Riya Sen          | Petrol
 Sohini Chatterjee | Petrol
 Ritwick Ghosh     | Petrol
 Arijit Sen        | Electric
 Arijit Sen        | Petrol
 Sohini Chatterjee | Diesel
 Ritwick Ghosh     | Electric
 Priyanka Dutta    | Petrol
 Anirban Mukherjee | Petrol
 Madhurima Roy     | Petrol
 Rahul Mehta       | Petrol
 Neha Sharma       | Petrol
 Karan Desai       | Diesel
 Aditi Verma       | Diesel
 Vikram Kapoor     | Petrol
 Sneha Malhotra    | Petrol
 Arjun Nair        | Petrol
 Pooja Menon       | Petrol
 Sourav Banerjee   | Diesel
 Riya Sen          | Diesel
 Arijit Sen        | Petrol
 Sohini Chatterjee | Petrol
 Ritwick Ghosh     | Diesel
 Priyanka Dutta    | Electric
(40 rows)
```

### Q10: List the customers whose total payments exceed the average total payment per customer

#### SQL

```sql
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
```

#### Output

```text
customer_id |       name        |      avg_payment      | total_payment 
-------------+-------------------+-----------------------+---------------
           1 | Arijit Sen        |    23894.000000000000 |     119470.00
           2 | Sohini Chatterjee |    37270.000000000000 |     149080.00
           3 | Ritwick Ghosh     |    21655.000000000000 |      86620.00
           4 | Priyanka Dutta    |    54240.000000000000 |     162720.00
           5 | Anirban Mukherjee | 3270.0000000000000000 |       6540.00
           6 | Madhurima Roy     |    29280.000000000000 |      58560.00
           7 | Rahul Mehta       |    26760.000000000000 |      53520.00
           8 | Neha Sharma       |    32520.000000000000 |      65040.00
           9 | Karan Desai       |    50460.000000000000 |     100920.00
          10 | Aditi Verma       |    20190.000000000000 |      40380.00
          11 | Vikram Kapoor     |    29580.000000000000 |      59160.00
          12 | Sneha Malhotra    |    29760.000000000000 |      59520.00
          13 | Arjun Nair        |    29160.000000000000 |      58320.00
          14 | Pooja Menon       |    48890.000000000000 |      97780.00
          15 | Sourav Banerjee   |    59750.000000000000 |     119500.00
          16 | Riya Sen          |    39840.000000000000 |      79680.00
(16 rows)
```
