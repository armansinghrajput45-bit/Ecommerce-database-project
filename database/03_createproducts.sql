CREATE TABLE products (
id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL ,
category VARCHAR (50),
price DECIMAL(10,2),
stock INT 
);
INSERT INTO products (product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 45000, 10),
('Mobile', 'Electronics', 18000, 25),
('Keyboard', 'Accessories', 1200, 30),
('Mouse', 'Accessories', 600, 40),
('Monitor', 'Electronics', 12000, 15),
('Headphones', 'Accessories', 1500, 20),
('Smart Watch', 'Electronics', 3500, 12),
('Tablet', 'Electronics', 22000, 8),
('Printer', 'Electronics', 8500, 7),
('USB Cable', 'Accessories', 250, 50),
('Power Bank', 'Accessories', 1800, 18),
('Webcam', 'Electronics', 2500, 14),
('Speaker', 'Electronics', 3000, 16),
('Pendrive', 'Accessories', 700, 35),
('Laptop Bag', 'Accessories', 900, 22);
