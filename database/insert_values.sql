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
('110075',  'New Delhi', 'Delhi');


-- Inserting 10 car models with varying fuel types, seating and pricing
INSERT INTO car_model (model, seats, ac, fuel_type, hourly_base_price) VALUES
('Maruti 800', 5, FALSE, 'Petrol', 300.00),
('Maruti Suzuki Wagon R', 5, TRUE, 'Petrol', 340.00),
('Hyundai Grand i10 Nios', 5, TRUE, 'Petrol', 380.00),
('Maruti Suzuki Swift Dzire', 5, TRUE, 'Petrol', 420.00),
('Tata Nexon EV', 5, TRUE, 'Electric', 480.00),
('Hyundai Creta', 5, TRUE, 'Diesel', 550.00),
('Toyota Innova Crysta', 7, TRUE, 'Diesel', 620.00),
('BMW 3 Series Gran Limousine', 5, TRUE, 'Diesel', 700.00),
('Honda City', 5, TRUE, 'Petrol', 500.00),
('Tata Punch', 5, TRUE, 'Petrol', 450.00);


-- Inserting 1 company owner and 9 private owners with location details
INSERT INTO car_owner (name, phone, aadhaar_no, pin_code, street) VALUES
('RentEase Pvt Ltd', '9830145210', NULL,NULL,NULL),
('Ananya Mukhopadhyay',     '9831012345', '278124590361', '700019', 'Ballygunge Circular Road'),
('Debashis Sengupta',     '9820056789', '452819637504', '700034', 'James Long Sarani, Behala'),
('Ritam Bhattacharya',       '9845098765', '936170285441', '700091', 'Salt Lake Sector V'),
('Siddharth Deshmukh',     '9876543210', '567890123456', '400053', 'Veera Desai Road, Andheri West'),
('Neha Kulkarni',    '9700045678', '789012345678', '400050', 'Hill Road, Bandra West'),
('Rohan Joshi',    '9830078901', '890123456789', '400076', 'Central Avenue, Hiranandani Gardens, Powai'),
('Vikramaditya Malhotra',    '9847023456', '901234567890', '110001', 'Barakhamba Road, Connaught Place'),
('Meera Iyer', '9822113344', '112233445566', '400050', 'Carter Road, Bandra'),
('Kabir Chawla', '9810012233', '223344556677', '110016', 'Green Park, New Delhi');

-- Inserting 12 cars with registration numbers linked to owners and models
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
('DL03CB5590', 'Tata Nexon EV', 'Available', 8),
('DL05AB7711', 'Honda City', 'Available', 1),
('WB10P4321', 'Tata Punch', 'Available', 2);



-- Inserting 20 customers with contact details and city-mapped addresses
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
('Aditi Verma', 'aditi.verma@gmail.com', '9811023456', '708451926374', '110001', 'Connaught Place'),
('Vikram Kapoor', 'vikram.kapoor@gmail.com', '9811122233', '482715936204', '110016', 'Hauz Khas'),
('Sneha Malhotra', 'sneha.malhotra@gmail.com', '9811144455', '618294735182', '110075', 'Dwarka Sector 12'),
('Arjun Nair', 'arjun.nair@gmail.com', '9822233344', '937152648105', '400053', 'Andheri West'),
('Pooja Menon', 'pooja.menon@gmail.com', '9822255566', '571824936710', '400076', 'Powai'),
('Sourav Banerjee', 'sourav.banerjee@gmail.com', '9831177788', '294817365021', '700016', 'Esplanade'),
('Riya Sen', 'riya.sen@gmail.com', '9831199900', '740512938461', '700091', 'Salt Lake'),
('Abhishek Das', 'abhishek.das@gmail.com', '9876112233', '831726495108', '700034', 'Behala'),
('Ananya Roy', 'ananya.roy@gmail.com', '9876134455', '165249837410', '700019', 'Ballygunge'),
('Rohan Gupta', 'rohan.gupta@gmail.com', '9898112233', '904182736551', '110001', 'Janpath'),
('Ishita Bose', 'ishita.bose@gmail.com', '9898134455', '356711824905', '400050', 'Bandra');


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


-- Inserting 40 bookings across months and car models.
-- Customers 17-20 intentionally have no bookings for LEFT JOIN practice.
INSERT INTO bookings
(customer_id,driver_id,car_id,booking_date,pickup_date,return_date) VALUES
-- Before Dec 2026 (10 bookings)
(1,1,1,'2026-09-05 10:00:00','2026-09-10 08:00:00','2026-09-10 14:00:00'),
(2,NULL,2,'2026-09-12 11:00:00','2026-09-18 09:00:00','2026-09-24 09:00:00'),
(3,2,3,'2026-10-01 09:00:00','2026-10-05 08:00:00','2026-10-07 08:00:00'),
(4,3,4,'2026-10-06 12:00:00','2026-10-10 08:00:00','2026-10-15 08:00:00'),
(5,NULL,5,'2026-10-15 09:00:00','2026-10-18 08:00:00','2026-10-18 18:00:00'),
(1,4,6,'2026-10-22 10:00:00','2026-10-25 10:00:00','2026-10-25 15:00:00'),
(6,NULL,7,'2026-11-01 09:00:00','2026-11-04 08:00:00','2026-11-08 08:00:00'),
(7,5,8,'2026-11-08 11:00:00','2026-11-10 08:00:00','2026-11-14 08:00:00'),
(8,NULL,9,'2026-11-13 09:00:00','2026-11-16 08:00:00','2026-11-20 08:00:00'),
(9,6,10,'2026-11-20 10:00:00','2026-11-23 08:00:00','2026-11-29 08:00:00'),

-- Dec 1 - Dec 3 (5 bookings)

(10,NULL,1,'2026-12-01 08:00:00','2026-12-01 12:00:00','2026-12-01 19:00:00'),
(11,7,2,'2026-12-01 09:00:00','2026-12-02 08:00:00','2026-12-05 08:00:00'),
(12,NULL,3,'2026-12-02 08:30:00','2026-12-02 12:00:00','2026-12-04 12:00:00'),
(13,8,4,'2026-12-02 09:30:00','2026-12-03 08:00:00','2026-12-07 08:00:00'),
(14,NULL,5,'2026-12-03 08:00:00','2026-12-03 10:00:00','2026-12-08 10:00:00'),

-- After Dec 3 (5 bookings)

(15,9,6,'2026-12-05 11:00:00','2026-12-10 08:00:00','2026-12-15 08:00:00'),
(16,NULL,7,'2026-12-06 09:00:00','2026-12-12 08:00:00','2026-12-18 08:00:00'),
(2,10,8,'2026-12-07 10:00:00','2026-12-20 08:00:00','2026-12-20 12:00:00'),
(3,NULL,9,'2026-12-08 09:00:00','2026-12-25 08:00:00','2026-12-25 13:00:00'),
(1,1,10,'2026-12-09 12:00:00','2027-01-04 08:00:00','2027-01-09 08:00:00'),

-- Extra September rows: repeated models and a broad duration range
(1,NULL,1,'2026-09-03 10:00:00','2026-09-05 08:00:00','2026-09-05 12:00:00'),
(2,2,2,'2026-09-07 11:00:00','2026-09-12 09:00:00','2026-09-14 09:00:00'),
(3,NULL,10,'2026-09-11 09:00:00','2026-09-15 08:00:00','2026-09-15 18:00:00'),
(4,3,11,'2026-09-15 12:00:00','2026-09-20 08:00:00','2026-09-22 08:00:00'),
(5,NULL,1,'2026-09-20 09:00:00','2026-09-24 08:00:00','2026-09-24 10:00:00'),
(6,5,4,'2026-09-25 10:00:00','2026-09-28 08:00:00','2026-09-30 08:00:00'),

-- Extra October rows
(7,NULL,1,'2026-10-02 10:00:00','2026-10-04 08:00:00','2026-10-04 12:00:00'),
(8,6,4,'2026-10-04 11:00:00','2026-10-08 08:00:00','2026-10-10 08:00:00'),
(9,NULL,2,'2026-10-09 09:00:00','2026-10-12 08:00:00','2026-10-12 20:00:00'),
(10,7,5,'2026-10-12 12:00:00','2026-10-16 08:00:00','2026-10-18 08:00:00'),
(11,NULL,11,'2026-10-18 09:00:00','2026-10-21 08:00:00','2026-10-21 14:00:00'),
(12,8,12,'2026-10-22 10:00:00','2026-10-26 08:00:00','2026-10-28 08:00:00'),

-- Extra November rows
(13,NULL,1,'2026-11-02 10:00:00','2026-11-05 08:00:00','2026-11-05 12:00:00'),
(14,9,4,'2026-11-04 11:00:00','2026-11-08 08:00:00','2026-11-10 08:00:00'),
(15,NULL,2,'2026-11-09 09:00:00','2026-11-12 08:00:00','2026-11-12 20:00:00'),
(16,10,5,'2026-11-12 12:00:00','2026-11-16 08:00:00','2026-11-18 08:00:00'),

-- Extra December rows include bookings overlapping the Dec 10-25 test period
(1,NULL,1,'2026-12-01 09:00:00','2026-12-09 08:00:00','2026-12-12 08:00:00'),
(2,2,4,'2026-12-02 10:00:00','2026-12-15 08:00:00','2026-12-17 08:00:00'),
(3,NULL,2,'2026-12-03 11:00:00','2026-12-08 08:00:00','2026-12-11 08:00:00'),
(4,3,10,'2026-12-04 12:00:00','2026-12-22 08:00:00','2026-12-26 08:00:00');


-- Inserting one payment record per booking with mixed methods and statuses
INSERT INTO payment (booking_id,payment_date,amount, payment_method,payment_status)
SELECT
    payment_data.booking_id,
    CASE
        WHEN payment_data.payment_status = 'Successful'
        THEN b.booking_date
        ELSE b.return_date
    END AS payment_date,

    ROUND(
        (
            m.hourly_base_price + COALESCE(d.hourly_rate, 0)
        ) * EXTRACT(EPOCH FROM (b.return_date - b.pickup_date)) / 3600,
        2
    ) + CASE
        -- Intentional discrepancies for practicing payment comparisons.
        WHEN payment_data.booking_id IN (5, 15, 25, 35) THEN 100.00
        ELSE 0.00
    END AS amount,

    payment_data.payment_method,
    payment_data.payment_status

FROM
(
    VALUES
    (1,'UPI','Successful'),
    (2,'credit card','Successful'),
    (3,'debit card','Successful'),
    (4,'UPI','Successful'),
    (5,'Cash','Pending'),
    (6,'UPI','Successful'),
    (7,'debit card','Successful'),
    (8,'credit card','Successful'),
    (9,'Cash','Pending'),
    (10,'UPI','Successful'),
    (11,'UPI','Successful'),
    (12,'credit card','Pending'),
    (13,'debit card','Successful'),
    (14,'UPI','Pending'),
    (15,'Cash','Pending'),
    (16,'credit card','Pending'),
    (17,'UPI','Pending'),
    (18,'debit card','Successful'),
    (19,'Cash','Pending'),
    (20,'credit card','Pending'),
    (21,'UPI','Successful'),
    (22,'credit card','Successful'),
    (23,'debit card','Successful'),
    (24,'UPI','Pending'),
    (25,'Cash','Successful'),
    (26,'credit card','Pending'),
    (27,'UPI','Successful'),
    (28,'debit card','Successful'),
    (29,'Cash','Pending'),
    (30,'credit card','Successful'),
    (31,'UPI','Successful'),
    (32,'debit card','Pending'),
    (33,'UPI','Successful'),
    (34,'credit card','Pending'),
    (35,'Cash','Successful'),
    (36,'debit card','Pending'),
    (37,'UPI','Successful'),
    (38,'credit card','Successful'),
    (39,'Cash','Pending'),
    (40,'debit card','Successful')

) AS payment_data
(
    booking_id,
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
