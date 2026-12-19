create table customer(c_id int primary key,
c_name varchar(50),
c_city varchar(50),
age int);

create table product(p_id int primary key,
p_name varchar(50),
p_price decimal(10,2));

create table orders(o_id int primary key,
c_id int,
p_id int,
o_ammount decimal(10,2),
o_date date,
foreign key(c_id)references customer(c_id),
foreign key(p_id)references product(p_id));

insert into customer values(101,'Kavita Ghule',
'Ahillyanagar',20);
insert into customer values(102,'Kavya Ghule',
'Ahillyanagar',21);
insert into customer values(103,'Aditya Narawade',
'Hyderabad',21);
insert into customer values(104,'Komal Mule',
'Pune',21);
insert into customer values(105,'vedant Pimparkar',
'Pune',19);
insert into customer values(106,'Vaishnavi Kadam',
'Nashik',22);
insert into customer values(107,'Akansha Yadav',
'Ahillyanagar',23);
insert into customer values(108,'Sonu Ghule',
'Ahillyanagar',21);
insert into customer values(109,'Vaibhav Zaware',
'Pune',26);
insert into customer values(110,'Sanket Choudhari',
'Mumbai',23);

insert into product values(01,'iphone 18ProMax',140000);
insert into product values(02,'MacBook',110000);
insert into product values(03,'Laptop',80000);
insert into product values(04,'TV-LCD',40000);
insert into product values(05,'AC',15000);
insert into product values(06,'Tab',20000);
insert into product values(07,'iphone 13ProMax',40000);
insert into product values(08,'HP Laptop',55000);
insert into product values(09,'Smartphone',17000);
insert into product values(10,'iphone 17ProMax',120000);


insert into orders values(111,101,02,5000,'2026-12-01');
insert into orders values(112,103,01,2000,'2026-12-02');
insert into orders values(113,102,03,55000,'2026-12-03');
insert into orders values(114,105,04,7000,'2026-11-30');
insert into orders values(115,104,05,4000,'2026-12-04');
insert into orders values(116,107,06,3000,'2026-12-05');
insert into orders values(117,106,07,4400,'2026-12-06');
insert into orders values(118,108,09,8000,'2026-12-07');
insert into orders values(119,109,08,9000,'2026-12-08');
insert into orders values(120,110,10,1000,'2026-12-09');

#1.Display all customer
select*from customer;

#2.Display all product
select*from product;

#3.Display all orders
select*from orders;

#4.Find customers from pune
select*from customer where c_city='Pune';

#5.Find Orders above rs 5000
select*from orders where o_ammount>5000;

#6.find top products
select*from product order by p_price desc;

#7.calculate total sales
select sum(o_ammount)as total_sales from orders;

#8.calculate average order value
select avg(o_ammount)as average_order_value from orders;

#9.Display customet asending order
select*from customer order by c_name asc;

#10.Display customet age asending order
select*from customer order by age asc;

#11.Show unique customer city
select distinct c_city from customer;

#12.display product name & price
select p_name,p_price from product;

#13.find customer whos age is 21 0r above
select*from customer where age>=21;

#14.find product wise sales rs.5000
select p_id,sum(o_ammount)as 
total_product_sales from orders 
group by p_id having sum(o_ammount)>5000;

#15.Calculate total sales for each customer
select c_id,sum(o_ammount)as 
customer_total_sales from orders group by c_id;

#16.find the lowest order ammount
select min(o_ammount) as lowest_order from orders;

#17.find cost more than rs.30000 
select*from product where p_price>30000;

#18.display all product name
select p_name from product;

#19.count total orders
select count(*) from orders;

#20.Find Customers from Hyderabad
select c_name from customer where c_city='Hyderabad';







