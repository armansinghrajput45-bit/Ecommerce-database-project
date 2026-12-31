CREATE TABLE orders (
id int primary KEY AUTO_INCREMENT ,
user_id INT ,
order_date DATE ,
total_amount DECIMAL ,
status VARCHAR (50),

FOREIGN KEY (user_id) 
REFERENCES users(id)
);
INSERT INTO orders (user_id , order_date, total_amount , status)
VALUES 
(1, '2026-12-20' , 5000 , 'Delivered'),
(2,'2026-12-21' , 1500 , 'Pending' ),
(1 ,'2026-12-22' , 2500 , 'Delivered'),
(3 ,'2026-12-23' ,3000 , 'Cancelled');