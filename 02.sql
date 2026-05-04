CREATE DATABASE db_HACKATHON2;
USE db_HACKATHON2;

CREATE TABLE Movies (
	movie_id VARCHAR(5) PRIMARY KEY NOT NULL,
    title VARCHAR(150) NOT NULL UNIQUE,
	genre VARCHAR(50) NOT NULL,
	duration INT NOT NULL,
	ticket_price DECIMAL(10,2) NOT NULL,
	status VARCHAR(20) NOT NULL

);

CREATE TABLE Customers(
	customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
	full_name VARCHAR(100) NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
	customer_type VARCHAR(50) NOT NULL

);

CREATE TABLE Bookings (
	booking_id INT PRIMARY KEY NOT NULL Auto_Increment,
	movie_id VARCHAR(5) NOT NULL,
    customer_id VARCHAR(5) NOT NULL,
    booking_date DATE NOT NULL,
	seat_number VARCHAR(10)

);

CREATE TABLE Payments (
	payment_id INT PRIMARY KEY NOT NULL Auto_Increment,
	booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
	payment_method VARCHAR(50) NOT NULL

);

INSERT INTO Movies (movie_id,title,genre,duration,ticket_price,status,release_year)VALUES
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing',2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended',2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing',2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended',2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing',2024);

INSERT INTO Customers (customer_id,full_name,email,phone,customer_type)VALUES
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');

INSERT INTO Bookings(booking_id ,movie_id ,customer_id ,booking_date,seat_number)VALUES
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08');

INSERT INTO Payments(payment_id,booking_id,amount,payment_method)VALUES
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ');

UPDATE Customers
SET customer_type = 'VIP'
WHERE customer_id = 'C02';

UPDATE Movies
SET ticket_price = ticket_price * 0.95
WHERE genre = 'Tâm lý';

DELETE FROM Payments
WHERE amount < 100000;

UPDATE Movies
SET status = 'Ended'
WHERE release_year < 2024;


SELECT * FROM db_hackathon2.movies;
SELECT * FROM db_hackathon2.bookings;
SELECT * FROM db_hackathon2.customers;
SELECT * FROM db_hackathon2.payments;