 CREATE TABLE addresses(
id  INT AUTO_INCREMENT PRIMARY KEY ,
user_id INT NOT NULL,
street VARCHAR(255),
city VARCHAR (100),
state VARCHAR(100),
pincode VARCHAR (100),
FOREIGN KEY (user_id)
REFERENCES users (id)
ON DELETE CASCADE
);
INSERT INTO addresses
(user_id, street, city, state, pincode)
VALUES
(1, 'Civil Lines', 'Chhatarpur', 'Madhya Pradesh', '471001'),
(1, 'MP Nagar', 'Bhopal', 'Madhya Pradesh', '462001'),
(2, 'University Road', 'Rewa', 'Madhya Pradesh', '486001'),
(3, 'Station Road', 'Katni', 'Madhya Pradesh', '483501'),
(3, 'Napier Town', 'Jabalpur', 'Madhya Pradesh', '482001');
select * from addresses;
select * from  addresses where user_id = 1;