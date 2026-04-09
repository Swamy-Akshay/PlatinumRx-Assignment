-- PlatinumRx Assignment
-- File: 01_Hotel_Schema_Setup.sql
-- Description: Creating tables and inserting sample data for Hotel Management System

-- ========================
-- TABLE: users
-- ========================
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);

INSERT INTO users VALUES
('u1', 'John Doe', '9876543210', 'john@example.com', 'ABC Street'),
('u2', 'Jane Smith', '9123456780', 'jane@example.com', 'XYZ Street'),
('u3', 'Mike Ross', '9988776655', 'mike@example.com', 'LMN Street');


-- ========================
-- TABLE: bookings
-- ========================
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR(20),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO bookings VALUES
('b1', '2021-11-10 10:00:00', '101', 'u1'),
('b2', '2021-11-15 12:00:00', '102', 'u2'),
('b3', '2021-10-05 09:30:00', '103', 'u1'),
('b4', '2021-10-20 14:00:00', '104', 'u3'),
('b5', '2021-09-25 18:00:00', '105', 'u2');


-- ========================
-- TABLE: items
-- ========================
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

INSERT INTO items VALUES
('i1', 'Tawa Paratha', 20),
('i2', 'Mix Veg', 100),
('i3', 'Paneer Butter Masala', 250),
('i4', 'Dal Fry', 150);


-- ========================
-- TABLE: booking_commercials
-- ========================
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date TIMESTAMP,
    item_id VARCHAR(50),
    item_quantity DECIMAL(5,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO booking_commercials VALUES
('bc1', 'b1', 'bill1', '2021-11-10 12:00:00', 'i1', 2),
('bc2', 'b1', 'bill1', '2021-11-10 12:00:00', 'i2', 1),
('bc3', 'b2', 'bill2', '2021-11-15 13:00:00', 'i3', 1),
('bc4', 'b3', 'bill3', '2021-10-05 10:00:00', 'i2', 5),
('bc5', 'b3', 'bill3', '2021-10-05 10:00:00', 'i4', 3),
('bc6', 'b4', 'bill4', '2021-10-20 15:00:00', 'i3', 4),
('bc7', 'b5', 'bill5', '2021-09-25 19:00:00', 'i1', 10);