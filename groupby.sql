create table customers(
    customer_id varchar(24),
	gender varchar(6),
	age int,
	annual_income int,
	spending_score int,
	profession varchar(24),
	work_experience int,
	family_size int);
    

copy customers from 'C:\Program Files\PostgreSQL\18\Customers.csv' CSV header;



select * from customers;



select profession,count(profession) as no_of_customers
from customers
where age>25
group by profession
order by no_of_customers desc;

select customer_id,gender, sum(spending_score) as total_spending_score
from customers
group by 1,2
order by 3 desc;

select profession,sum(spending_score) as total_spend_profession
from customers
group by 1
order by 2 desc;



