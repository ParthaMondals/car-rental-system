-- Inserting 10 pincodes across major Indian cities
INSERT INTO pincodes (pin_code, city, state) VALUES
('700016', 'Kolkata', 'West Bengal'),
('700019', 'Kolkata', 'West Bengal'), 
('700034', 'Kolkata', 'West Bengal'),
('700091', 'Kolkata', 'West Bengal'),
('400053', 'Mumbai', 'Maharashtra'), 
('400050', 'Mumbai', 'Maharashtra'), 
('400076', 'Mumbai', 'Maharashtra'), 
('110001', 'New Delhi', 'Delhi'),        
('110016', 'New Delhi', 'Delhi'),     
('110075', 'New Delhi', 'Delhi');


-- Inserting 10 car models with varying fuel types, seating and pricing
INSERT INTO car_model (model, seats, ac, fuel_type, hourly_base_price) VALUES
('Maruti 800', 5, FALSE, 'Petrol', 300.00),
('Maruti Suzuki Wagon R', 5, TRUE, 'Petrol', 340.00),
('Hyundai Grand i10 Nios', 5, TRUE, 'Petrol', 380.00),
('Maruti Suzuki Swift Dzire', 5, TRUE, 'Petrol', 420.00),
('Tata Nexon EV', 5, TRUE, 'Electric', 480.00),
('Hyundai Creta', 5, TRUE, 'Diesel', 550.00),
('Toyota Innova Crysta', 7, TRUE, 'Diesel', 620.00),
('BMW 3 Series Gran Limousine', 5, TRUE, 'Petrol', 700.00);


-- Inserting 1 company owner and 9 private owners with location details
INSERT INTO car_owner (name, phone, aadhaar_no, pin_code, street) VALUES
('RentEase Pvt Ltd', '9800000001', NULL,           '700001', '1 Dalhousie Square'),
('Rajesh Kumar',     '9831012345', '234567890123', '110001', '52 Rajpath Marg'),
('Priya Sharma',     '9820056789', '345678901234', '400001', '17 Nariman Point'),
('Arjun Nair',       '9845098765', '456789012345', '560001', '9 Indiranagar 100 Feet Road'),
('Sunita Verma',     '9876543210', '567890123456', '110092', '24 Lajpat Nagar Road'),
('Mohammed Irfan',   '9444011234', '678901234567', '600001', '6 Anna Salai'),
('Deepika Reddy',    '9700045678', '789012345678', '500001', '30 Banjara Hills Road'),
('Amit Banerjee',    '9830078901', '890123456789', '700016', '13 Rashbehari Avenue'),
('Kavitha Menon',    '9847023456', '901234567890', '400069', '41 Linking Road'),
('Suresh Patel',     '9898056789', '012345678901', '700091', '7 Gariahat Road');

-- Inserting 10 cars with registration numbers linked to owners and models
INSERT INTO car (registration_no, model, availability_status,owner_id) VALUES
('WB02AP4512', 'Maruti Suzuki Swift Dzire', 'Available', 1), 
('MH01DE7890', 'Hyundai Creta', 'Available', 1),      
('DL01CA3421', 'Toyota Innova Crysta', 'Available', 1),  
('WB06K9123', 'Maruti Suzuki Swift Dzire', 'Available', 2),
('MH02FR6543', 'Hyundai Creta', 'Available', 5), 
('MH01EE0007', 'BMW 3 Series Gran Limousine', 'Available', 6), 
('WB04H2310', 'Maruti 800', 'Available', 3), 
('WB08M7741', 'Maruti Suzuki Wagon R', 'Available', 4),
('MH03CP8812', 'Hyundai Grand i10 Nios', 'Available', 7), 
('DL03CB5590', 'Tata Nexon EV', 'Available', 8);



-- Inserting 10 customers with contact details and city-mapped addresses
INSERT INTO customer (name, email, phone_no, aadhaar, pin_code, street) VALUES
('Arijit Sen', 'arijit.sen@gmail.com', '9831045678', '391758264071', '700016', 'Park Street'),
('Sohini Chatterjee', 'sohini.chatterjee@gmail.com', '9874123650', '760281943515', '700019', 'Ballygunge Circular Road'),
('Ritwick Ghosh', 'ritwick.ghosh@gmail.com', '9903567812', '504637182968', '700034', 'Behala Chowrasta'),
('Priyanka Dutta', 'priyanka.dutta@gmail.com', '9876541230', '289471650324', '700091', 'Sector V'),
('Anirban Mukherjee', 'anirban.mukherjee@gmail.com', '9830012456', '637905218470', '700016', 'Camac Street'),
('Madhurima Roy', 'madhurima.roy@gmail.com', '9748123654', '812564397103', '700019', 'Hindustan Park'),
('Rahul Mehta', 'rahul.mehta@gmail.com', '9820456712', '475120869352', '400053', 'Lokhandwala Complex'),
('Neha Sharma', 'neha.sharma@gmail.com', '9892013478', '923847561240', '400050', 'Hill Road'),
('Karan Desai', 'karan.desai@gmail.com', '9819876543', '156732480985', '400076', 'Powai Lake Road'),
('Aditi Verma', 'aditi.verma@gmail.com', '9811023456', '708451926374', '110001', 'Connaught Place');


-- Inserting 10 drivers with experience, status and city-mapped addresses
INSERT INTO driver (name, email, phone_no, aadhaar, experience, status, pin_code, street, hourly_rate) VALUES
('Subhajit Das', 'subhajit.das@gmail.com', '9831178426', '204918374625', 8, 'Available', '700016', 'Park Street', 180.00),
('Prasenjit Ghosh', 'prasenjit.ghosh@gmail.com', '9874312056', '318492057361', 12, 'Available', '700019', 'Ballygunge Place', 220.00),
('Sourav Mukherjee', 'sourav.mukherjee@gmail.com', '9903128457', '429057183642', 5, 'Available', '700034', 'Behala Chowrasta', 160.00),
('Anindya Roy', 'anindya.roy@gmail.com', '9748563210', '530194826573', 15, 'on leave', '700091', 'Salt Lake Sector V', 250.00),
('Biswajit Sen', 'biswajit.sen@gmail.com', '9830087412', '641820935714', 10, 'Available', '700016', 'Camac Street', 200.00),
('Debarghya Chatterjee', 'debarghya.chatterjee@gmail.com', '9874456123', '752931046825', 7, 'Available', '700019', 'Gariahat Road', 175.00),
('Rakesh Mehta', 'rakesh.mehta@gmail.com', '9820457812', '863042157936', 11, 'Available', '400053', 'Lokhandwala Complex', 230.00),
('Vikram Sharma', 'vikram.sharma@gmail.com', '9892134567', '974153268047', 6, 'Available', '400050', 'Hill Road', 170.00),
('Nilesh Desai', 'nilesh.desai@gmail.com', '9819765432', '285264379158', 14, 'Available', '400076', 'Powai Lake Road', 240.00),
('Aman Verma', 'aman.verma@gmail.com', '9811024785', '396375480269', 9, 'Available', '110001', 'Connaught Place', 210.00);


-- Inserting 10 bookings with self-drive and driver-assigned rentals
INSERT INTO bookings (customer_id, driver_id, car_id, booking_date, pickup_date, return_date) VALUES
(1, 1, 1, '2026-11-10 09:30:00', '2026-12-01 10:00:00', '2026-12-01 17:00:00'),
(2, 2, 2, '2026-11-11 11:00:00', '2026-11-13 00:00:00', '2026-11-16 00:00:00'),
(3, 3, 3, '2026-11-12 14:15:00', '2026-11-14 09:00:00', '2026-11-14 22:00:00'),
(4, NULL, 4, '2026-11-13 16:45:00', '2026-11-25 00:00:00', '2026-11-29 00:00:00'),
(5, 5, 4, '2026-11-18 08:20:00', '2026-12-01 15:00:00', '2026-12-01 18:00:00'),
(6, NULL, 7, '2026-11-14 10:00:00', '2026-11-28 00:00:00', '2026-11-30 00:00:00'),
(1, 6, 8, '2026-11-19 12:30:00', '2026-11-29 11:00:00', '2026-11-29 17:00:00'),
(7, 7, 6, '2026-11-15 15:10:00', '2026-11-29 00:00:00', '2026-11-30 00:00:00'),
(8, NULL, 9, '2026-11-17 09:00:00', '2026-11-30 0:00:00', '2026-12-02 00:00:00'),
(10, NULL, 9, '2026-11-18 13:40:00', '2026-12-05 00:00:00', '2026-12-08 00:00:00');


-- Inserting 10 payment records with mixed methods and statuses
INSERT INTO payment
(booking_id, payment_date, amount, payment_method, payment_status)

SELECT
    payment_data.booking_id,
    payment_data.payment_date,

    CASE
        WHEN d.hourly_rate IS NULL THEN
            m.hourly_base_price * (
                5 * EXTRACT(DAY FROM (b.return_date - b.pickup_date))
                + EXTRACT(HOUR FROM (b.return_date - b.pickup_date))
            )

        ELSE
            (d.hourly_rate + m.hourly_base_price) * (
                5 * EXTRACT(DAY FROM (b.return_date - b.pickup_date))
                + EXTRACT(HOUR FROM (b.return_date - b.pickup_date))
            )
    END AS amount,

    payment_data.payment_method,
    payment_data.payment_status

FROM (
    VALUES
    (1, '2026-11-10 09:35:00'::timestamp, 'UPI', 'Successful'),
    (2, '2026-11-11 11:05:00'::timestamp, 'credit card', 'Successful'),
    (3, '2026-11-12 14:20:00'::timestamp, 'debit card', 'Successful'),
    (4, '2026-11-13 16:50:00'::timestamp, 'UPI', 'Successful'),
    (5, '2026-11-18 08:25:00'::timestamp, 'Cash', 'Pending'),
    (6, '2026-11-14 10:10:00'::timestamp, 'UPI', 'Successful'),
    (7, '2026-11-19 12:35:00'::timestamp, 'debit card', 'Successful'),
    (8, '2026-11-15 15:15:00'::timestamp, 'credit card', 'Successful'),
    (9, '2026-11-17 09:10:00'::timestamp, 'Cash', 'Pending'),
    (10, '2026-11-18 13:45:00'::timestamp, 'UPI', 'Successful')
) AS payment_data
(
    booking_id,
    payment_date,
    payment_method,
    payment_status
)

JOIN bookings b
    ON payment_data.booking_id = b.booking_id

JOIN car c
    ON b.car_id = c.car_id

JOIN car_model m
    ON c.model = m.model

LEFT JOIN driver d
    ON b.driver_id = d.driver_id

ORDER BY payment_data.booking_id;

