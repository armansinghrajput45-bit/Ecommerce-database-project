select 
  users.first_name,
  addresses.city
FROM users 
INNER JOIN addresses 
ON users.id = addresses.user_id;  
select 
  users.first_name,
  addresses.city
FROM users 
left JOIN addresses 
ON users.id = addresses.user_id  

union 

select 
  users.first_name,
  addresses.city
FROM users 
right  JOIN addresses 
ON users.id = addresses.user_id;  


select *
from users 
inner join addresses 
on users.id = addresses.user_id ;

select * from users 
left join addresses 
on users.id  = addresses.user_id;

select * from users 
right join addresses 
on users.id  = addresses.user_id;

select * from products 
where category = 'Electronics';
update products 
set price = 48000
where id = 1 ;


alter table products 
add column category_id int ;
alter table products 
add constraint fk_category
foreign key (category_id)
references categories(id);
desc products;


select * from products ;
set sql_safe_updates = 0 ;
update products p 
join categories c 
on p.category = c.category_name 
set p.category_id = c.id;


select 
p.product_name ,
p.price ,
c.category_name 
from products p 
inner join categories c 
on p.category_id = c.id ;


select id , product_name , price 
from products ;
select id , user_id 
from orders ;


select 
order_id ,
sum(quantity * price) as 
calculated_total
from order_details
group by order_id ;

describe payments ;


select 
o.id as order_id ,
o.user_id,
o.total_amount,
o.status as order_status,
p.amount as payment_amount,
p.payment_method,
p.payment_status
from orders o 
join payments p 
on o.id = p.order_id ;

select 
o.id as order_id ,
o.status as order_status ,
p.payment_status,
case 
   when o.total_amount<>p.amount
   then 'amount mismatch'
   
   when o.status = 'cancelled'
   and p.payment_status = 'success'
   then 'check refund '
   
   when p.payment_status = 'pending'
   then 'payment pending '
   
   else 'ok'
   end as payment_check 
from orders o 
join payments p 
on o.id = p.order_id;
   

select 
u.first_name ,
o.id as order_id, 
o.total_amount ,
p.payment_method,
p.payment_status
from users u 
join orders o 
on u.id = o.user_id
join payments p 
on o.id = p.order_id;

select 
  u.id ,
  u.first_name ,
  count(o.id) as total_orders 
from users u 
left join orders o 
on u.id = o.user_id
group by u.id , u.first_name ;