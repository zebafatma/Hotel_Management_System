CREATE DATABASE hoteldb;
USE hoteldb;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE Room (
    room_no INT PRIMARY KEY,
    type VARCHAR(20),
    status VARCHAR(20),
    price DECIMAL(10, 2),
    floor INT
);

CREATE TABLE Booking (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    room_no INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (room_no) REFERENCES Room(room_no)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    mode VARCHAR(20),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

CREATE TABLE Maintenance (
    maintenance_id INT PRIMARY KEY,
    room_no INT,
    issue VARCHAR(255),
    reported_on DATE,
    status VARCHAR(50),
    FOREIGN KEY (room_no) REFERENCES Room(room_no)
);

INSERT INTO Customer VALUES
(1, 'Alice', 'Female', '9876543210', 'alice@mail.com'),
(2, 'Bob', 'Male', '8765432109', 'bob@mail.com'),
(3, 'Charlie', 'Male', '7654321098', 'charlie@mail.com'),
(4, 'Daisy', 'Female', '6543210987', 'daisy@mail.com'),
(5, 'Eva', 'Female', '5432109876', 'eva@mail.com');

INSERT INTO Room VALUES
(101, 'Single', 'available', 1500.00, 1),
(102, 'Double', 'available', 2500.00, 1),
(201, 'Suite', 'booked', 5000.00, 2),
(202, 'Single', 'maintenance', 1500.00, 2),
(301, 'Double', 'available', 2500.00, 3);

INSERT INTO Booking VALUES
(1, 1, 101, '2025-05-15', '2025-05-18'),
(2, 2, 201, '2025-05-14', '2025-05-17'),
(3, 3, 301, '2025-05-13', '2025-05-14'),
(4, 4, 102, '2025-05-12', '2025-05-13'),
(5, 5, 201, '2025-05-11', '2025-05-12');

INSERT INTO Payment VALUES
(1, 1, 4500.00, '2025-05-15', 'Card'),
(2, 2, 15000.00, '2025-05-14', 'UPI'),
(3, 3, 2500.00, '2025-05-13', 'Cash'),
(4, 4, 2500.00, '2025-05-12', 'Card'),
(5, 5, 5000.00, '2025-05-11', 'UPI');

INSERT INTO Maintenance VALUES
(1, 202, 'AC not working', '2025-05-14', 'Reported'),
(2, 301, 'Leaking tap', '2025-05-13', 'Resolved'),
(3, 102, 'TV broken', '2025-05-12', 'In Progress'),
(4, 101, 'Door lock jammed', '2025-05-11', 'Resolved'),
(5, 201, 'Lighting issue', '2025-05-10', 'Reported');

UPDATE Room SET status = 'booked' WHERE room_no = 102;

DELETE FROM Maintenance WHERE maintenance_id = 3;

ALTER TABLE Customer ADD address VARCHAR(255);

CREATE VIEW AvailableRooms AS
SELECT * FROM Room WHERE status = 'available';

SELECT * FROM AvailableRooms;

DELIMITER //

CREATE TRIGGER trg_update_room_status
AFTER INSERT ON Booking
FOR EACH ROW
BEGIN
    UPDATE Room SET status = 'booked' WHERE room_no = NEW.room_no;
END;
//

DELIMITER ;

