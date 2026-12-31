
CREATE TABLE order_details (
id INT PRIMARY KEY AUTO_INCREMENT ,
order_id INT ,
product_id INT,
quantity INT ,
price DECIMAL (10,2),

FOREIGN KEY (order_id)
REFERENCES orders(id) ,
FOREIGN KEY (product_id)
REFERENCES products(id) 
);
insert into order_details
(order_id ,product_id , quantity ,
price)
values 
(16,1,1,48000),
(16,4,2,600),
(17,3,1,1200),
(18,2,1,18000),
(18,6,1,1500),
(19,5,1,1200);
