create schema Travel_Booking_System;
use Travel_Booking_System;
CREATE TABLE locations (
location_id INT PRIMARY KEY AUTO_INCREMENT,
country VARCHAR(100) NOT NULL,
city VARCHAR(100) NOT NULL,
airport_code VARCHAR(10),
timezone VARCHAR(50)
);
/* 2. Table: customers
Stores customer personal details. */
 
CREATE TABLE customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(150) NOT NULL,
email VARCHAR(120) UNIQUE NOT NULL,
phone VARCHAR(20),
address VARCHAR(255),
location_id INT,
FOREIGN KEY (location_id) REFERENCES locations(location_id)
);
/* 3. Table: flights
Stores flight information. */

CREATE TABLE flights (
flight_id INT PRIMARY KEY AUTO_INCREMENT,
flight_number VARCHAR(10) NOT NULL,
airline VARCHAR(100),
departure_location INT,
arrival_location INT,
price DECIMAL(10,2),
FOREIGN KEY (departure_location) REFERENCES locations(location_id),
FOREIGN KEY (arrival_location) REFERENCES locations(location_id)
);
/* 4. Table: hotels
Stores hotel details. */
 
CREATE TABLE hotels (
hotel_id INT PRIMARY KEY AUTO_INCREMENT,
hotel_name VARCHAR(150) NOT NULL,
location_id INT,
star_rating INT,
price_per_night DECIMAL(10,2),
FOREIGN KEY (location_id) REFERENCES locations(location_id)
);
/* 5. Table: reservations
Stores flight or hotel reservation records. */

CREATE TABLE reservations (
reservation_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
reservation_type VARCHAR(20),  -- flight or hotel
reservation_date DATE,
status VARCHAR(20),
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
/* 6. Table: flight_bookings
Stores booking details for flights only. */

CREATE TABLE flight_bookings (
flight_booking_id INT PRIMARY KEY AUTO_INCREMENT,
reservation_id INT,
flight_id INT,
seat_class VARCHAR(50),
seat_number VARCHAR(10),
FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id),
FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);
/* 7. Table: hotel_bookings
Stores booking details for hotels. */

CREATE TABLE hotel_bookings (
hotel_booking_id INT PRIMARY KEY AUTO_INCREMENT,
reservation_id INT,
hotel_id INT,
check_in DATE,
check_out DATE,
FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id),
FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);
/* 8. Table: payment_details
Stores payment transactions. */
CREATE TABLE payment_details (
payment_id INT PRIMARY KEY AUTO_INCREMENT,
reservation_id INT,
amount DECIMAL(10,2),
payment_method VARCHAR(50),
payment_date DATE,
FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id)
);

INSERT INTO locations (location_id, country, city, airport_code, timezone) VALUES
(1,'India','Delhi','DEL','IST'),
(2,'India','Mumbai','BOM','IST'),
(3,'India','Chennai','MAA','IST'),
(4,'India','Bengaluru','BLR','IST'),
(5,'India','Hyderabad','HYD','IST'),
(6,'India','Kolkata','CCU','IST'),
(7,'India','Pune','PNQ','IST'),
(8,'India','Jaipur','JAI','IST'),
(9,'India','Ahmedabad','AMD','IST'),
(10,'India','Goa','GOI','IST'),
(11,'USA','New York','JFK','EST'),
(12,'USA','Chicago','ORD','CST'),
(13,'USA','Los Angeles','LAX','PST'),
(14,'USA','San Francisco','SFO','PST'),
(15,'USA','Dallas','DFW','CST'),
(16,'UAE','Dubai','DXB','GST'),
(17,'UAE','Abu Dhabi','AUH','GST'),
(18,'UK','London','LHR','GMT'),
(19,'UK','Manchester','MAN','GMT'),
(20,'Singapore','Singapore','SIN','SGT'),
(21,'Germany','Frankfurt','FRA','CET'),
(22,'Germany','Berlin','BER','CET'),
(23,'France','Paris','CDG','CET'),
(24,'Italy','Rome','FCO','CET'),
(25,'Japan','Tokyo','HND','JST'),
(26,'Japan','Osaka','KIX','JST'),
(27,'Australia','Sydney','SYD','AEST'),
(28,'Australia','Melbourne','MEL','AEST'),
(29,'Canada','Toronto','YYZ','EST'),
(30,'Canada','Vancouver','YVR','PST'),
(31,'Qatar','Doha','DOH','AST'),
(32,'Thailand','Bangkok','BKK','ICT'),
(33,'Malaysia','Kuala Lumpur','KUL','MYT'),
(34,'Indonesia','Jakarta','CGK','WIB'),
(35,'Sri Lanka','Colombo','CMB','IST'),
(36,'South Korea','Seoul','ICN','KST'),
(37,'China','Beijing','PEK','CST'),
(38,'China','Shanghai','PVG','CST'),
(39,'Spain','Madrid','MAD','CET'),
(40,'Spain','Barcelona','BCN','CET'),
(41,'Turkey','Istanbul','IST','TRT'),
(42,'Russia','Moscow','SVO','MSK'),
(43,'Netherlands','Amsterdam','AMS','CET'),
(44,'Switzerland','Zurich','ZRH','CET'),
(45,'Nepal','Kathmandu','KTM','NPT'),
(46,'Egypt','Cairo','CAI','EET'),
(47,'South Africa','Johannesburg','JNB','SAST'),
(48,'Brazil','Sao Paulo','GRU','BRT'),
(49,'Mexico','Mexico City','MEX','CST'),
(50,'Singapore','Changi','SIN','SGT');

INSERT INTO customers (customer_id, full_name, email, phone, address, location_id) VALUES
(1,'Customer 1','customer1@mail.com','900000001','Address 1',1),
(2,'Customer 2','customer2@mail.com','900000002','Address 2',2),
(3,'Customer 3','customer3@mail.com','900000003','Address 3',3),
(4,'Customer 4','customer4@mail.com','900000004','Address 4',4),
(5,'Customer 5','customer5@mail.com','900000005','Address 5',5),
(6,'Customer 6','customer6@mail.com','900000006','Address 6',6),
(7,'Customer 7','customer7@mail.com','900000007','Address 7',7),
(8,'Customer 8','customer8@mail.com','900000008','Address 8',8),
(9,'Customer 9','customer9@mail.com','900000009','Address 9',9),
(10,'Customer 10','customer10@mail.com','900000010','Address 10',10),
(11,'Customer 11','customer11@mail.com','900000011','Address 11',11),
(12,'Customer 12','customer12@mail.com','900000012','Address 12',12),
(13,'Customer 13','customer13@mail.com','900000013','Address 13',13),
(14,'Customer 14','customer14@mail.com','900000014','Address 14',14),
(15,'Customer 15','customer15@mail.com','900000015','Address 15',15),
(16,'Customer 16','customer16@mail.com','900000016','Address 16',16),
(17,'Customer 17','customer17@mail.com','900000017','Address 17',17),
(18,'Customer 18','customer18@mail.com','900000018','Address 18',18),
(19,'Customer 19','customer19@mail.com','900000019','Address 19',19),
(20,'Customer 20','customer20@mail.com','900000020','Address 20',20),
(21,'Customer 21','customer21@mail.com','900000021','Address 21',21),
(22,'Customer 22','customer22@mail.com','900000022','Address 22',22),
(23,'Customer 23','customer23@mail.com','900000023','Address 23',23),
(24,'Customer 24','customer24@mail.com','900000024','Address 24',24),
(25,'Customer 25','customer25@mail.com','900000025','Address 25',25),
(26,'Customer 26','customer26@mail.com','900000026','Address 26',26),
(27,'Customer 27','customer27@mail.com','900000027','Address 27',27),
(28,'Customer 28','customer28@mail.com','900000028','Address 28',28),
(29,'Customer 29','customer29@mail.com','900000029','Address 29',29),
(30,'Customer 30','customer30@mail.com','900000030','Address 30',30),
(31,'Customer 31','customer31@mail.com','900000031','Address 31',31),
(32,'Customer 32','customer32@mail.com','900000032','Address 32',32),
(33,'Customer 33','customer33@mail.com','900000033','Address 33',33),
(34,'Customer 34','customer34@mail.com','900000034','Address 34',34),
(35,'Customer 35','customer35@mail.com','900000035','Address 35',35),
(36,'Customer 36','customer36@mail.com','900000036','Address 36',36),
(37,'Customer 37','customer37@mail.com','900000037','Address 37',37),
(38,'Customer 38','customer38@mail.com','900000038','Address 38',38),
(39,'Customer 39','customer39@mail.com','900000039','Address 39',39),
(40,'Customer 40','customer40@mail.com','900000040','Address 40',40),
(41,'Customer 41','customer41@mail.com','900000041','Address 41',41),
(42,'Customer 42','customer42@mail.com','900000042','Address 42',42),
(43,'Customer 43','customer43@mail.com','900000043','Address 43',43),
(44,'Customer 44','customer44@mail.com','900000044','Address 44',44),
(45,'Customer 45','customer45@mail.com','900000045','Address 45',45),
(46,'Customer 46','customer46@mail.com','900000046','Address 46',46),
(47,'Customer 47','customer47@mail.com','900000047','Address 47',47),
(48,'Customer 48','customer48@mail.com','900000048','Address 48',48),
(49,'Customer 49','customer49@mail.com','900000049','Address 49',49),
(50,'Customer 50','customer50@mail.com','900000050','Address 50',50);

INSERT INTO flights (flight_id, flight_number, airline, departure_location, arrival_location, price) VALUES
(1,'FL1001','IndiGo',1,26,5000),
(2,'FL1002','Air India',2,27,5100),
(3,'FL1003','Vistara',3,28,5200),
(4,'FL1004','SpiceJet',4,29,5300),
(5,'FL1005','GoFirst',5,30,5400),
(6,'FL1006','IndiGo',6,31,5500),
(7,'FL1007','Air India',7,32,5600),
(8,'FL1008','Vistara',8,33,5700),
(9,'FL1009','SpiceJet',9,34,5800),
(10,'FL1010','GoFirst',10,35,5900),
(11,'FL1011','IndiGo',11,36,6000),
(12,'FL1012','Air India',12,37,6100),
(13,'FL1013','Vistara',13,38,6200),
(14,'FL1014','SpiceJet',14,39,6300),
(15,'FL1015','GoFirst',15,40,6400),
(16,'FL1016','IndiGo',16,41,6500),
(17,'FL1017','Air India',17,42,6600),
(18,'FL1018','Vistara',18,43,6700),
(19,'FL1019','SpiceJet',19,44,6800),
(20,'FL1020','GoFirst',20,45,6900),
(21,'FL1021','IndiGo',21,46,7000),
(22,'FL1022','Air India',22,47,7100),
(23,'FL1023','Vistara',23,48,7200),
(24,'FL1024','SpiceJet',24,49,7300),
(25,'FL1025','GoFirst',25,50,7400),
(26,'FL1026','IndiGo',1,27,7500),
(27,'FL1027','Air India',2,28,7600),
(28,'FL1028','Vistara',3,29,7700),
(29,'FL1029','SpiceJet',4,30,7800),
(30,'FL1030','GoFirst',5,31,7900),
(31,'FL1031','IndiGo',6,32,8000),
(32,'FL1032','Air India',7,33,8100),
(33,'FL1033','Vistara',8,34,8200),
(34,'FL1034','SpiceJet',9,35,8300),
(35,'FL1035','GoFirst',10,36,8400),
(36,'FL1036','IndiGo',11,37,8500),
(37,'FL1037','Air India',12,38,8600),
(38,'FL1038','Vistara',13,39,8700),
(39,'FL1039','SpiceJet',14,40,8800),
(40,'FL1040','GoFirst',15,41,8900),
(41,'FL1041','IndiGo',16,42,9000),
(42,'FL1042','Air India',17,43,9100),
(43,'FL1043','Vistara',18,44,9200),
(44,'FL1044','SpiceJet',19,45,9300),
(45,'FL1045','GoFirst',20,46,9400),
(46,'FL1046','IndiGo',21,47,9500),
(47,'FL1047','Air India',22,48,9600),
(48,'FL1048','Vistara',23,49,9700),
(49,'FL1049','SpiceJet',24,50,9800),
(50,'FL1050','GoFirst',25,26,9900);

INSERT INTO hotels (hotel_id, hotel_name, location_id, star_rating, price_per_night) VALUES
(1, 'Hotel Elite Residency', 1, 5, 6500),
(2, 'City Comfort Inn', 2, 4, 4800),
(3, 'Grand Stay Hotel', 3, 3, 3500),
(4, 'Luxury Palace', 4, 5, 7200),
(5, 'Urban View Suites', 5, 4, 5200),
(6, 'Golden Leaf Hotel', 6, 3, 3300),
(7, 'Skyline Towers', 7, 4, 5500),
(8, 'Royal Orchid Stay', 8, 5, 7000),
(9, 'Palm Tree Resort', 9, 4, 5100),
(10, 'Ocean Bay Resort', 10, 5, 7600),
(11, 'Sunrise Comforts', 11, 3, 4000),
(12, 'Metro Luxury Inn', 12, 4, 5300),
(13, 'Silver Peak Hotel', 13, 5, 6900),
(14, 'Green Valley Stay', 14, 4, 5200),
(15, 'Blue Pearl Residency', 15, 3, 4100),
(16, 'Starline Suites', 16, 4, 5400),
(17, 'Dreamland Resort', 17, 5, 7200),
(18, 'The Capital Suites', 18, 4, 5800),
(19, 'Royal Crown Hotel', 19, 5, 7500),
(20, 'Urban Paradise Inn', 20, 4, 5900),
(21, 'Brighton Heights', 21, 5, 7700),
(22, 'Central Plaza Hotel', 22, 4, 5100),
(23, 'Ocean View Suites', 23, 5, 7800),
(24, 'Sunset Heritage', 24, 4, 5200),
(25, 'Mountain Crest Inn', 25, 5, 8100),
(26, 'Comfort Palace', 26, 4, 5300),
(27, 'Crystal Sands Resort', 27, 5, 8300),
(28, 'Sky High Suites', 28, 4, 6200),
(29, 'Palm Valley Resort', 29, 5, 8400),
(30, 'Lake View Residency', 30, 4, 5800),
(31, 'City Crown Hotel', 31, 3, 4200),
(32, 'Elite Comfort Suites', 32, 4, 5400),
(33, 'Heritage Deluxe Inn', 33, 5, 7600),
(34, 'Royal Serenity Hotel', 34, 4, 6200),
(35, 'Premium Stay Palace', 35, 5, 8500),
(36, 'Moonlight Comfort Inn', 36, 4, 5600),
(37, 'White Lotus Resort', 37, 5, 8800),
(38, 'Emerald Inn', 38, 4, 5900),
(39, 'Maple Grand Hotel', 39, 4, 6100),
(40, 'Sunrise Palace', 40, 5, 8200),
(41, 'Cityline Suites', 41, 4, 5300),
(42, 'Snowpeak Resort', 42, 5, 9100),
(43, 'The Crystal Plaza', 43, 4, 6400),
(44, 'Urban Bliss Hotel', 44, 3, 4500),
(45, 'Harbor Light Resort', 45, 5, 8700),
(46, 'Crown Jewel Inn', 46, 4, 6000),
(47, 'Sky Breeze Suites', 47, 4, 6200),
(48, 'Infinite Bay Resort', 48, 5, 9000),
(49, 'Golden Sunset Inn', 49, 4, 5800),
(50, 'Pearl Coast Resort', 50, 5, 9500);

INSERT INTO reservations (reservation_id, customer_id, reservation_type, reservation_date, status) VALUES
(1, 1, 'flight', '2025-01-05', 'confirmed'),
(2, 2, 'hotel', '2025-01-06', 'pending'),
(3, 3, 'flight', '2025-01-07', 'confirmed'),
(4, 4, 'hotel', '2025-01-08', 'cancelled'),
(5, 5, 'flight', '2025-01-09', 'confirmed'),
(6, 6, 'hotel', '2025-01-10', 'pending'),
(7, 7, 'flight', '2025-01-11', 'confirmed'),
(8, 8, 'hotel', '2025-01-12', 'confirmed'),
(9, 9, 'flight', '2025-01-13', 'pending'),
(10, 10, 'hotel', '2025-01-14', 'confirmed'),
(11, 11, 'flight', '2025-01-15', 'confirmed'),
(12, 12, 'hotel', '2025-01-16', 'pending'),
(13, 13, 'flight', '2025-01-17', 'confirmed'),
(14, 14, 'hotel', '2025-01-18', 'confirmed'),
(15, 15, 'flight', '2025-01-19', 'pending'),
(16, 16, 'hotel', '2025-01-20', 'confirmed'),
(17, 17, 'flight', '2025-01-21', 'confirmed'),
(18, 18, 'hotel', '2025-01-22', 'pending'),
(19, 19, 'flight', '2025-01-23', 'confirmed'),
(20, 20, 'hotel', '2025-01-24', 'confirmed'),
(21, 21, 'flight', '2025-01-25', 'pending'),
(22, 22, 'hotel', '2025-01-26', 'confirmed'),
(23, 23, 'flight', '2025-01-27', 'confirmed'),
(24, 24, 'hotel', '2025-01-28', 'pending'),
(25, 25, 'flight', '2025-01-29', 'confirmed'),
(26, 26, 'hotel', '2025-01-30', 'confirmed'),
(27, 27, 'flight', '2025-02-01', 'pending'),
(28, 28, 'hotel', '2025-02-02', 'confirmed'),
(29, 29, 'flight', '2025-02-03', 'confirmed'),
(30, 30, 'hotel', '2025-02-04', 'cancelled'),
(31, 31, 'flight', '2025-02-05', 'confirmed'),
(32, 32, 'hotel', '2025-02-06', 'pending'),
(33, 33, 'flight', '2025-02-07', 'confirmed'),
(34, 34, 'hotel', '2025-02-08', 'confirmed'),
(35, 35, 'flight', '2025-02-09', 'pending'),
(36, 36, 'hotel', '2025-02-10', 'confirmed'),
(37, 37, 'flight', '2025-02-11', 'confirmed'),
(38, 38, 'hotel', '2025-02-12', 'pending'),
(39, 39, 'flight', '2025-02-13', 'confirmed'),
(40, 40, 'hotel', '2025-02-14', 'confirmed'),
(41, 41, 'flight', '2025-02-15', 'pending'),
(42, 42, 'hotel', '2025-02-16', 'confirmed'),
(43, 43, 'flight', '2025-02-17', 'confirmed'),
(44, 44, 'hotel', '2025-02-18', 'cancelled'),
(45, 45, 'flight', '2025-02-19', 'confirmed'),
(46, 46, 'hotel', '2025-02-20', 'pending'),
(47, 47, 'flight', '2025-02-21', 'confirmed'),
(48, 48, 'hotel', '2025-02-22', 'confirmed'),
(49, 49, 'flight', '2025-02-23', 'pending'),
(50, 50, 'hotel', '2025-02-24', 'confirmed');

INSERT INTO flight_bookings (flight_booking_id, reservation_id, flight_id, seat_class, seat_number) VALUES
(1,1,1,'Economy','A1'),
(2,3,2,'Business','B2'),
(3,5,3,'Economy','A3'),
(4,7,4,'First','F1'),
(5,9,5,'Economy','C4'),
(6,11,6,'Business','B5'),
(7,13,7,'Economy','A6'),
(8,15,8,'First','F2'),
(9,17,9,'Economy','C7'),
(10,19,10,'Business','B8'),
(11,21,11,'Economy','A9'),
(12,23,12,'First','F3'),
(13,25,13,'Economy','C10'),
(14,27,14,'Business','B11'),
(15,29,15,'Economy','A12'),
(16,31,16,'First','F4'),
(17,33,17,'Economy','C13'),
(18,35,18,'Business','B14'),
(19,37,19,'Economy','A15'),
(20,39,20,'First','F5'),
(21,41,21,'Economy','C16'),
(22,43,22,'Business','B17'),
(23,45,23,'Economy','A18'),
(24,47,24,'First','F6'),
(25,49,25,'Economy','C19'),
(26,1,26,'Business','B1'),
(27,3,27,'Economy','A2'),
(28,5,28,'First','F7'),
(29,7,29,'Economy','C3'),
(30,9,30,'Business','B4'),
(31,11,31,'Economy','A5'),
(32,13,32,'First','F8'),
(33,15,33,'Economy','C6'),
(34,17,34,'Business','B7'),
(35,19,35,'Economy','A8'),
(36,21,36,'First','F9'),
(37,23,37,'Economy','C9'),
(38,25,38,'Business','B10'),
(39,27,39,'Economy','A11'),
(40,29,40,'First','F10'),
(41,31,41,'Economy','C12'),
(42,33,42,'Business','B13'),
(43,35,43,'Economy','A14'),
(44,37,44,'First','F11'),
(45,39,45,'Economy','C15'),
(46,41,46,'Business','B16'),
(47,43,47,'Economy','A17'),
(48,45,48,'First','F12'),
(49,47,49,'Economy','C18'),
(50,49,50,'Business','B19');

INSERT INTO hotel_bookings (hotel_booking_id, reservation_id, hotel_id, check_in, check_out) VALUES
(1,2,1,'2025-03-01','2025-03-05'),
(2,4,2,'2025-03-02','2025-03-06'),
(3,6,3,'2025-03-03','2025-03-07'),
(4,8,4,'2025-03-04','2025-03-08'),
(5,10,5,'2025-03-05','2025-03-09'),
(6,12,6,'2025-03-06','2025-03-10'),
(7,14,7,'2025-03-07','2025-03-11'),
(8,16,8,'2025-03-08','2025-03-12'),
(9,18,9,'2025-03-09','2025-03-13'),
(10,20,10,'2025-03-10','2025-03-14'),
(11,22,11,'2025-03-11','2025-03-15'),
(12,24,12,'2025-03-12','2025-03-16'),
(13,26,13,'2025-03-13','2025-03-17'),
(14,28,14,'2025-03-14','2025-03-18'),
(15,30,15,'2025-03-15','2025-03-19'),
(16,32,16,'2025-03-16','2025-03-20'),
(17,34,17,'2025-03-17','2025-03-21'),
(18,36,18,'2025-03-18','2025-03-22'),
(19,38,19,'2025-03-19','2025-03-23'),
(20,40,20,'2025-03-20','2025-03-24'),
(21,42,21,'2025-03-21','2025-03-25'),
(22,44,22,'2025-03-22','2025-03-26'),
(23,46,23,'2025-03-23','2025-03-27'),
(24,48,24,'2025-03-24','2025-03-28'),
(25,50,25,'2025-03-25','2025-03-29'),
(26,2,26,'2025-04-01','2025-04-05'),
(27,4,27,'2025-04-02','2025-04-06'),
(28,6,28,'2025-04-03','2025-04-07'),
(29,8,29,'2025-04-04','2025-04-08'),
(30,10,30,'2025-04-05','2025-04-09'),
(31,12,31,'2025-04-06','2025-04-10'),
(32,14,32,'2025-04-07','2025-04-11'),
(33,16,33,'2025-04-08','2025-04-12'),
(34,18,34,'2025-04-09','2025-04-13'),
(35,20,35,'2025-04-10','2025-04-14'),
(36,22,36,'2025-04-11','2025-04-15'),
(37,24,37,'2025-04-12','2025-04-16'),
(38,26,38,'2025-04-13','2025-04-17'),
(39,28,39,'2025-04-14','2025-04-18'),
(40,30,40,'2025-04-15','2025-04-19'),
(41,32,41,'2025-04-16','2025-04-20'),
(42,34,42,'2025-04-17','2025-04-21'),
(43,36,43,'2025-04-18','2025-04-22'),
(44,38,44,'2025-04-19','2025-04-23'),
(45,40,45,'2025-04-20','2025-04-24'),
(46,42,46,'2025-04-21','2025-04-25'),
(47,44,47,'2025-04-22','2025-04-26'),
(48,46,48,'2025-04-23','2025-04-27'),
(49,48,49,'2025-04-24','2025-04-28'),
(50,50,50,'2025-04-25','2025-04-29');

INSERT INTO payment_details (payment_id, reservation_id, amount, payment_method, payment_date) VALUES
(1,1,5000,'UPI','2025-01-05'),
(2,2,4500,'Card','2025-01-06'),
(3,3,5200,'UPI','2025-01-07'),
(4,4,3800,'Cash','2025-01-08'),
(5,5,5600,'Card','2025-01-09'),
(6,6,4800,'UPI','2025-01-10'),
(7,7,6200,'Card','2025-01-11'),
(8,8,5100,'Cash','2025-01-12'),
(9,9,5700,'UPI','2025-01-13'),
(10,10,6000,'Card','2025-01-14'),
(11,11,6300,'UPI','2025-01-15'),
(12,12,4900,'Cash','2025-01-16'),
(13,13,6500,'UPI','2025-01-17'),
(14,14,5200,'Card','2025-01-18'),
(15,15,6800,'UPI','2025-01-19'),
(16,16,5300,'Cash','2025-01-20'),
(17,17,7000,'Card','2025-01-21'),
(18,18,5600,'UPI','2025-01-22'),
(19,19,7200,'Card','2025-01-23'),
(20,20,5400,'UPI','2025-01-24'),
(21,21,7400,'Card','2025-01-25'),
(22,22,5800,'Cash','2025-01-26'),
(23,23,7600,'UPI','2025-01-27'),
(24,24,6100,'Card','2025-01-28'),
(25,25,7800,'UPI','2025-01-29'),
(26,26,6200,'Cash','2025-01-30'),
(27,27,8000,'UPI','2025-02-01'),
(28,28,6300,'Card','2025-02-02'),
(29,29,8200,'UPI','2025-02-03'),
(30,30,6400,'Cash','2025-02-04'),
(31,31,8400,'UPI','2025-02-05'),
(32,32,6500,'Card','2025-02-06'),
(33,33,8600,'UPI','2025-02-07'),
(34,34,6600,'Cash','2025-02-08'),
(35,35,8800,'UPI','2025-02-09'),
(36,36,6700,'Card','2025-02-10'),
(37,37,9000,'UPI','2025-02-11'),
(38,38,6800,'Cash','2025-02-12'),
(39,39,9200,'UPI','2025-02-13'),
(40,40,6900,'Card','2025-02-14'),
(41,41,9400,'UPI','2025-02-15'),
(42,42,7000,'Cash','2025-02-16'),
(43,43,9600,'UPI','2025-02-17'),
(44,44,7100,'Card','2025-02-18'),
(45,45,9800,'UPI','2025-02-19'),
(46,46,7200,'Cash','2025-02-20'),
(47,47,9900,'UPI','2025-02-21'),
(48,48,7300,'Card','2025-02-22'),
(49,49,10200,'UPI','2025-02-23'),
(50,50,10400,'Card','2025-02-24');

-- Q1. Classify reservations as Flight or Hotel for reporting.
SELECT reservation_id,
CASE
WHEN reservation_type = 'flight' THEN 'Flight Booking'
ELSE 'Hotel Booking'
END AS booking_category
FROM reservations;

-- Q2 identify whether a reservation is Completed or Pending based on the availability of booking records.

SELECT reservation_id,customer_id,
CASE
WHEN status = 'confirmed'
THEN 'Completed'
ELSE 'pending'
END AS status
FROM reservations;

-- Q3 In the travel booking system, find customers who have made more than one reservation.

SELECT customer_id FROM reservations
GROUP BY customer_id HAVING COUNT(reservation_id) > 1;

-- Q4 Find the total number of flight reservations made by each customer.

SELECT customer_id, COUNT(reservation_id) AS total_flights FROM reservations
WHERE reservation_type = 'flight' GROUP BY customer_id;

-- Q5 Fetch the next 3 expensive hotels after skipping the first 3.
SELECT hotel_name, price_per_night FROM hotels
ORDER BY price_per_night DESC LIMIT 3 OFFSET 3;

-- Q6 Show customer name and their reservation details.

SELECT c.full_name, r.reservation_type FROM customers c
JOIN reservations r ON c.customer_id = r.customer_id;

-- Q7 List all customers even if they never booked anything.

SELECT c.full_name, r.reservation_id FROM customers c
LEFT JOIN reservations r ON c.customer_id = r.customer_id;

-- Q8. Display hotel name and customer who booked it.

SELECT h.hotel_name, c.full_name FROM hotel_bookings hb
JOIN hotels h ON hb.hotel_id = h.hotel_id
JOIN reservations r ON hb.reservation_id = r.reservation_id
JOIN customers c ON r.customer_id = c.customer_id;

-- Q9. Find customers who booked flights.
SELECT DISTINCT c.full_name
FROM customers c
JOIN reservations r
ON c.customer_id = r.customer_id
WHERE r.reservation_type = 'flight';

-- Q10. Find customers who never made a reservation.
SELECT c.full_name
FROM customers c
LEFT JOIN reservations r
ON c.customer_id = r.customer_id
WHERE r.reservation_id IS NULL;

-- Q11. Find hotels that are costlier than all other hotels.

SELECT hotel_name
FROM hotels
WHERE price_per_night = (
SELECT MAX(price_per_night) FROM hotels
);

-- Q12 Find customers who have made a reservation but have NOT booked any flight.

SELECT c.customer_id, c.full_name
FROM customers c
WHERE c.customer_id IN (
SELECT r.customer_id
FROM reservations r
WHERE r.reservation_type = 'hotel'
);

-- Q13. Find reservations that have payments.

SELECT *
FROM reservations
WHERE reservation_id IN (
SELECT reservation_id
FROM payment_details
);

-- Q14. Fetch hotels located in cities where customers exist.

SELECT hotel_name
FROM hotels
WHERE location_id IN (
SELECT location_id
FROM customers
);

-- Q15 List flights where the departure city and arrival city belong to different countries.

SELECT f.flight_number,
dep.city AS departure_city,
dep.country AS departure_country,
arr.city AS arrival_city,
arr.country AS arrival_country
FROM flights f
JOIN locations dep
ON f.departure_location = dep.location_id
JOIN locations arr
ON f.arrival_location = arr.location_id
WHERE dep.country <> (
SELECT country
FROM locations
WHERE location_id = f.arrival_location
);

-- Q16. Assign row numbers to hotels.

SELECT hotel_name,ROW_NUMBER() OVER () AS row_num
FROM hotels;

-- Q17. Rank customers based on payment amount.

SELECT c.full_name, p.amount,
RANK() OVER (ORDER BY p.amount DESC) AS payment_rank
FROM customers c
JOIN reservations r ON c.customer_id = r.customer_id
JOIN payment_details p ON r.reservation_id = p.reservation_id;

-- Q18. Show previous payment value using window function.

SELECT payment_id, amount,
LAG(amount) OVER () AS previous_amount
FROM payment_details;

-- Q19. Rank hotels within each location.
SELECT hotel_name, location_id,
RANK() OVER (PARTITION BY location_id ORDER BY price_per_night DESC) AS rank_in_location
FROM hotels;

-- Q20. Use CTE to list international flights

WITH flight_routes AS (
SELECT f.flight_number, dep.country AS departure_country,arr.country AS arrival_country FROM flights f
JOIN locations dep ON f.departure_location = dep.location_id
JOIN locations arr ON f.arrival_location = arr.location_id
)
SELECT * FROM flight_routes
WHERE departure_country <> arrival_country;

-- Q21. Use CTE to find premium hotels (4 or 5 star)

WITH premium_hotels AS (
SELECT hotel_id, hotel_name, star_rating
FROM hotels
WHERE star_rating >= 4
)
SELECT * FROM premium_hotels;

-- Q22. Use CTE to list cities having both flights and hotels

WITH flight_cities AS (
SELECT DISTINCT departure_location AS location_id
FROM flights
),
hotel_cities AS (
SELECT DISTINCT location_id
FROM hotels
)
SELECT l.city, l.country
FROM locations l
WHERE l.location_id IN (SELECT location_id FROM flight_cities)
AND l.location_id IN (SELECT location_id FROM hotel_cities);

-- Q23. Create a view for customer booking information.

CREATE VIEW customer_booking_view AS
SELECT c.full_name, r.reservation_type
FROM customers c
JOIN reservations r
ON c.customer_id = r.customer_id;

-- Q24. Fetch data from the view.
SELECT * FROM customer_booking_view;

-- Q25. Stored Procedure to list all booked seat details

CREATE PROCEDURE get_all_flight_seat_bookings()
SELECT flight_booking_id,flight_id,seat_class,seat_number
FROM flight_bookings;

CALL get_all_flight_seat_bookings();

-- Q26. Stored Procedure to list all hotel booking records

CREATE PROCEDURE get_all_hotel_bookings()
SELECT hotel_booking_id,hotel_id,check_in,check_out
FROM hotel_bookings;
CALL get_all_hotel_bookings();














