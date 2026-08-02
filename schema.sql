CREATE DATABASE IF NOT EXISTS barber_db;
USE barber_db;

CREATE TABLE IF NOT EXISTS appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_phone VARCHAR(20) NOT NULL,
    barber_name VARCHAR(50) NOT NULL,
    service VARCHAR(100) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time VARCHAR(20) NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample Initial Data
INSERT INTO appointments (customer_name, customer_phone, barber_name, service, appointment_date, appointment_time, status) VALUES
('Rahul Sharma', '9876543210', 'Leyon', 'Hair Cut', CURDATE(), '10:00 AM', 'Pending'),
('Aman Verma', '9876543211', 'David', 'Hair + Beard', CURDATE(), '11:30 AM', 'Booked'),
('Rohit Singh', '9876543212', 'Sam', 'Premium Grooming', CURDATE(), '01:00 PM', 'Completed'),
('Aditya Kumar', '9876543213', 'Denim', 'Hair Spa', CURDATE(), '03:00 PM', 'Pending'),
('Vikas Yadav', '9876543214', 'Leyon', 'Beard Styling', CURDATE(), '05:30 PM', 'Booked');
