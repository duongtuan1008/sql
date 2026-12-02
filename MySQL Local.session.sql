CREATE DATABASE IF NOT EXISTS iot_sensor_data
-- tạo database với tên iot_sensor_data nếu chưa tồn tại
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE iot_sensor_data;
-- select database iot_sensor_data để sử dụng

SELECT VERSION();
-- tạo bảng Users nếu chưa tồn tại với các cột id, username, password_hash, email và created_at. Cột id là khóa chính và tự động tăng. Cột username và email là duy nhất và không được để trống. Cột created_at mặc định là thời gian hiện tại khi bản ghi được tạo.
CREATE TABLE IF NOT EXISTS Users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- add dữ liệu vào bảng Users nếu chưa tồn tại bản ghi với username là 'admin', password_hash là '123456' và email là '
INSERT IGNORE INTO Users (username, password_hash, email)
VALUES ('admin', '123456', 'admin@gmail.com');
-- hiển thị toàn bộ dữ liệu trong bảng Users và danh sách các bảng trong database iot_sensor_data
SELECT * FROM Users;
SHOW TABLES FROM iot_sensor_data;