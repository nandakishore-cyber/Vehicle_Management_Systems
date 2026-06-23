CREATE DATABASE IF NOT EXISTS vehicle_service;
USE vehicle_service;

CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(15),
    password VARCHAR(100),
    role VARCHAR(20) DEFAULT 'customer'
);

CREATE TABLE IF NOT EXISTS vehicles (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    vehicle_name VARCHAR(50),
    vehicle_number VARCHAR(20),
    vehicle_model VARCHAR(20),
    vehicle_type VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    vehicle_id INT,
    service_type VARCHAR(50),
    booking_date DATE,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id) ON DELETE CASCADE
);

INSERT IGNORE INTO users (name, email, phone, password, role) VALUES
('Admin', 'admin@example.com', '0000000000', 'admin123', 'admin');
