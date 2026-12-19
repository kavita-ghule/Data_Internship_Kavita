
create table customer (
    c_id int primary key,
    c_name varchar(50),
    c_city varchar(50),
    age int
);

create table product (
    p_id int primary key,
    p_name varchar(50),
    p_price numeric(10,2),
    category varchar(50)
);

create table orders (
    o_id int primary key,
    c_id int references customer(c_id),
    p_id int references product(p_id),
    o_amount numeric(10,2),
    o_date date
);

create table employees (
    employee_id int primary key,
    employee_name varchar(50),
    salary numeric(10,2)
);

-- insert customer data

insert into customer values
(1, 'Amit', 'Pune', 25),
(2, 'Priya', 'Mumbai', 24),
(3, 'Rahul', 'Nashik', 28),
(4, 'Sneha', 'Pune', 23),
(5, 'Pooja', 'Nagar', 26),
(6, 'Rohan', 'Mumbai', 27);

-- insert product data

insert into product values
(101, 'Laptop', 50000, 'Electronics'),
(102, 'Mobile', 20000, 'Electronics'),
(103, 'Headphones', 3000, 'Electronics'),
(104, 'Keyboard', 1500, 'Electronics'),
(105, 'Chair', 5000, 'Furniture'),
(106, 'Table', 8000, 'Furniture'),
(107, 'Sofa', 25000, 'Furniture'),
(108, 'Desk', 6000, 'Furniture');

-- insert orders data

insert into orders values
(1, 1, 101, 50000, '2026-10-05'),
(2, 2, 102, 20000, '2026-10-10'),
(3, 3, 105, 5000, '2026-10-15'),
(4, 1, 103, 3000, '2026-10-20'),
(5, 4, 106, 8000, '2026-11-02'),
(6, 5, 104, 1500, '2026-11-08'),
(7, 2, 107, 25000, '2026-11-12'),
(8, 3, 108, 6000, '2026-11-18'),
(9, 6, 101, 50000, '2026-11-22'),
(10, 1, 102, 20000, '2026-12-01'),
(11, 4, 103, 3000, '2026-12-05'),
(12, 5, 105, 5000, '2026-12-06'),
(13, 2, 106, 8000, '2026-12-06'),
(14, 6, 107, 25000, '2026-12-06'),
(15, 3, 104, 1500, '2026-12-06');

-- insert employee data

insert into employees values
(1, 'Amit', 30000),
(2, 'Rahul', 45000),
(3, 'Priya', 40000),
(4, 'Sneha', 45000),
(5, 'Pooja', 35000);

#1. top 3 customers
select
    customer.c_name,
    sum(orders.o_amount) as total_amount
from customer
join orders
on customer.c_id = orders.c_id
group by customer.c_id, customer.c_name
order by total_amount desc
limit 3;

#2. top 3 products per category
with product_ranking as (
    select
        p_name,
        category,
        p_price,
        row_number() over (
            partition by category
            order by p_price desc
        ) as row_num
    from product
)
select *
from product_ranking
where row_num <= 3;


#3. customer ranking
select
    customer.c_name,
    sum(orders.o_amount) as total_amount,
    rank() over (
        order by sum(orders.o_amount) desc
    ) as customer_rank
from customer
join orders
on customer.c_id = orders.c_id
group by customer.c_id, customer.c_name;


4. monthly revenue
select
    date_trunc('month', o_date)::date as month,
    sum(o_amount) as monthly_revenue
from orders
group by date_trunc('month', o_date)
order by month;


#5. previous month's revenue
with monthly_revenue as(
    select
        date_trunc('month', o_date)::date as month,
        sum(o_amount) as revenue
    from orders
    group by date_trunc('month', o_date))
select
    month,
    revenue,
    lag(revenue) over (order by month) as previous_month_revenue
from monthly_revenue;


#6. month-over-month growth
with monthly_revenue as (
    select
        date_trunc('month', o_date)::date as month,
        sum(o_amount) as revenue
    from orders
    group by date_trunc('month', o_date)
),
revenue_comparison as (
    select
        month,
        revenue,
        lag(revenue) over (order by month) as previous_revenue
    from monthly_revenue
)
select
    month,
    revenue,
    previous_revenue,
    round(
        (revenue - previous_revenue) * 100.0
        / nullif(previous_revenue, 0), 2
    ) as growth_percentage
from revenue_comparison;


#7. employee salary ranking
select
    employee_name,
    salary,
    rank() over (order by salary desc) as salary_rank
from employees;