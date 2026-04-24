create database miniProject;
use miniProject;

create table customer (
	cus_id int auto_increment primary key,
    cus_name varchar(100) not null,
	email varchar(100) unique not null,
    gender tinyint not null check(gender in (1, 0)),
    birth date
);

create table category (
	cat_id int auto_increment primary key,
    cat_name varchar(100) not null
);

create table product (
	pro_id int auto_increment primary key,
    pro_name varchar(100) not null unique,
	price decimal(10, 2) not null,
    cat_id int,
    foreign key (cat_id) references category (cat_id)
);

create table orders (
	order_id int auto_increment primary key,
    cus_id int,
    foreign key (cus_id) references customer (cus_id),
    order_date date not null
);

create table order_detail (
	order_detail_id int auto_increment primary key,
	order_id int,
    foreign key (order_id) references orders (order_id),
    pro_id int,
    foreign key (pro_id) references product (pro_id),
    quantity int not null,
    total_price decimal (10, 2) not null,
    unique(order_id, pro_id)
);

INSERT INTO customer (cus_name, email, gender, birth) VALUES
('Nguyen Van A', 'a@gmail.com', 1, '2000-05-10'),
('Tran Thi B', 'b@gmail.com', 0, '1998-03-22'),
('Le Van C', 'c@gmail.com', 1, '2001-11-15'),
('Pham Thi D', 'd@gmail.com', 0, '1995-07-08'),
('Hoang Van E', 'e@gmail.com', 1, '1999-01-30');

INSERT INTO category (cat_name) VALUES
('Điện thoại'),
('Laptop'),
('Phụ kiện'),
('Tablet'),
('Đồng hồ');

INSERT INTO product (pro_name, price, cat_id) VALUES
('iPhone 15', 25000000, 1),
('MacBook Air M2', 28000000, 2),
('AirPods Pro', 5000000, 3),
('iPad Pro', 20000000, 4),
('Apple Watch', 8000000, 5);

INSERT INTO orders (cus_id, order_date) VALUES
(1, '2026-04-01'),
(2, '2026-04-02'),
(3, '2026-04-03'),
(1, '2026-04-04'),
(4, '2026-04-05');

INSERT INTO order_detail (order_id, pro_id, quantity, total_price) VALUES
(1, 1, 1, 25000000),
(1, 3, 2, 10000000),
(2, 2, 1, 28000000),
(3, 4, 1, 20000000),
(4, 5, 2, 16000000);

update product
set price = 23000000
where pro_id = 1;

update customer
set email = 'a1@gmail.com'
where cus_id = 1;

delete from order_detail
where order_detail_id = 1;

select
	cus_name,
    email,
    case
		when gender = 1 then 'male'
        else 'female'
	end as gender
from customer;

select cus_name, year(now()) - year(birth) as age
from customer
order by birth desc
limit 2;

select o.order_id, o.order_date, c.cus_name
from orders o
inner join customer c
on c.cus_id = o.cus_id;

select c.cat_name, count(p.pro_id) as total_product
from category c
inner join product p
on p.cat_id = c.cat_id
group by c.cat_id
having count(p.pro_id) >= 2;

select pro_name, price
from product
where price > (
	select avg(price)
    from product
);

select cus_name
from customer 
where cus_id not in (
	select cus_id
    from orders
);

select p.pro_name
from product p
where p.price in (
	select max(p2.price)
    from product p2
    where p2.cat_id = p.cat_id
);