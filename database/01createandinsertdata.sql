use ecommerce_db ;

CREATE TABLE users (
id INT AUTO_INCREMENT PRIMARY KEY ,
first_name VARCHAR (50) NOT NULL, 
last_name VARCHAR(50) NOT NULL ,
email VARCHAR (100) UNIQUE NOT NULL ,
phone VARCHAR(15) ,
password VARCHAR(255) NOT NULL ,
created_at TIMESTAMP DEFAULT current_timestamp
);
INSERT INTO users ( first_name , last_name , email , phone , password)
values ('Arman' , 'Rajput' , ' arman@email.com','9752439323','pass123'),
('Rahul','Sharma','rahul@gmail.com','78654353523','pass124'),
('Aman' , 'Verma' ,'aman@gmail.com',9988776655,'pass342'
);
