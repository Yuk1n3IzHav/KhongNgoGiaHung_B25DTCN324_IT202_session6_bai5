-- Phân tích:
-- Phép toán NOT IN tương đương với chuỗi AND và khi bất cứ giá trị nào so sánh với NULL thì sẽ đều trả về UNKNOWN
-- Giải pháp: LEFT JOIN + IS NULL
-- Tạo bảng
CREATE DATABASE session_6_bai_5;
USE session_6_bai_5;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL
);

CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT,
    status VARCHAR(20)
);

INSERT INTO Rooms (room_id, room_name) VALUES
(1, 'Deluxe'),
(2, 'Suite'),
(3, 'Standard'),
(4, 'Family'),
(5, 'Single');

INSERT INTO Bookings (room_id, status) VALUES
(1, 'COMPLETED'),
(1, 'CANCELLED'),
(2, 'COMPLETED'),
(3, 'COMPLETED'),
(NULL, 'FAILED');

SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;