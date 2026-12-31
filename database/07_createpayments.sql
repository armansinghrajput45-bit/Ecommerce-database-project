CREATE TABLE payments (
id INT PRIMARY KEY AUTO_INCREMENT ,
order_id INT ,
payment_date DATE ,
amount DECIMAL (10,2),
payment_method VARCHAR (50) ,
payment_status VARCHAR (50),

FOREIGN KEY (order_id)
REFERENCES orders(id)
);
insert into payments
(order_id , payment_date , amount , payment_method ,payment_status)
values
(16,'2026-12-20',49200,'upi','success'),
(17,'2026-12-21',1200,'Card','success'),
(18 , '2026-12-22',19500,'upi','pending'),
(19 , '2026-12-23' ,12000,'cash','success');
