create table SQL_Assignment(
customer_id	numeric,
full_name varchar,
email varchar,
phone varchar,
city varchar,
join_date date
);

copy SQL_Assignment from 'C:\Program Files\PostgreSQL\18\SQL_Assignment1.csv'CSV header;
select * from SQL_Assignment;


create table product(
product_id	int, 
product_name varchar,
category varchar,
price int,
stock int
);
copy product from 'C:\Program Files\PostgreSQL\18\product.csv'CSV header;
select * from product;

create table orders(
order_id int,
customer_id int,
order_date date,
order_status varchar,
total_amount int
);
copy orders from 'C:\Program Files\PostgreSQL\18\orders.csv'CSV header;
select * from orders;

create table order_items(
order_item_id int,
order_id int,
product_id int,
quantity int,
unit_price int

);
copy order_items from 'C:\Program Files\PostgreSQL\18\order_items.csv'CSV header;
select * from order_items;

create table payments(
payment_id int,
order_id int,
payment_date date,
payment_method varchar,
amount int
)

copy payments from 'C:\Program Files\PostgreSQL\18\payments.csv'CSV header;
select* from payments;

create table shipments(
shipment_id int,
order_id int,
shipped_date date,
delivery_date date,
courier varchar
)

copy shipments from 'C:\Program Files\PostgreSQL\18\shipments.csv'CSV header;
select * from shipments;

create table sales_facts(
sale_id int,
order_id int,
product_id int,
quantity int,
total_sale_amount int,
sale_date date
)

copy sales_facts from 'C:\Program Files\PostgreSQL\18\sales_facts.csv'CSV header;
select * from sales_facts;


1. Select all customer information.
select * from SQL_Assignment;

2. Show customer names and city only.
select full_name,city from SQL_Assignment;

3. List all products with price greater than ₹1000.
select product_name  from product where price>1000;

4. Display customers from Chennai.
select full_name from SQL_Assignment where city='Chennai';

5. Get the list of products in the “Electronics” category.
select * from product where category='Electronics';

6. Show details of orders placed in 2024.
select * from orders where order_date between '2024-01-01' and '2024-12-31';

7. Find customers who joined after January 1, 2023.
select join_date from SQL_Assignment where join_date>'2023-01-01';

8. Sort products by price in descending order.
select * from product order by price desc;

9. Show first 10 customers.
select * from SQL_Assignment limit 10;

10. Count how many products are available.
select count(product_name) from product;

B. Intermediate SQL Queries

11. Count total number of orders.
select count(orders) from orders;

12. Find average order amount.
select avg(total_amount) from orders;

13. Find the most expensive product.
select product_name from product order by price desc limit 1;

14. Display all distinct customer cities.
select distinct city from SQL_Assignment;

15. Show category-wise product count.
select count(product_name),category from product group by category;

16. List products whose price is between ₹500 and ₹5000.
select * from product where price between 500 and 5000;

17. Find customers whose name starts with “S”.
select* from SQL_Assignment where full_name like 'S%';

18. Retrieve orders where total_amount > average order amount.


19. Get total revenue generated.
select sum(total_sale_amount) from sales_facts;

20. Display total spending per customer.
---INNER JOIN---
select orders.customer_id,full_name,city,total_amount
from SQL_Assignment inner join orders
on SQL_Assignment.customer_id=orders.customer_id;

select a.customer_id,full_name,city,total_amount
from SQL_Assignment as a
inner join 
orders as b
on a.customer_id=b.customer_id;

-----LEFT JOIN----
select a.full_name,a.city,a.customer_id,
b.order_status,b.total_amount
from SQL_Assignment as  a
left join orders as b
on a.customer_id=b.customer_id
and b.total_amount>10000;


----FULL JOIN----
select a.full_name,a.city,a.customer_id,
b.order_status,b.total_amount,b.customer_id
from SQL_Assignment as  a
full join orders as b
on a.customer_id=b.customer_id
order by a.customer_id,b.customer_id;









