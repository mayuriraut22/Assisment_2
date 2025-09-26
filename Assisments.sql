-- create table sales(sale_id int,	product_id int,	customer_id int, sale_date date, quantity int,  
-- unit_price real, discount real, total_sale real, salesperson_id int, region varchar);

-- create table product (product_id int, product_name varchar,	category varchar, price real, stock_quantity int,
-- supplier_id int, reorder_level int,	discontinued bool, created_at date,	updated_at date);

-- create table orders (order_id int, customer_id int,	order_date date, shipping_date date, status varchar,
-- total_amount real, payment_method varchar, billing_address varchar, shipping_address varchar, shipper_id int);

-- create table customer (customer_id int,	first_name varchar, last_name varchar,	email varchar, phone varchar,	
-- address  varchar, city varchar,	state varchar, country varchar,	account_creation_date varchar);

-- create table employee (employee_id int,	first_name varchar,	last_name varchar, salary int,	
-- hire_date date,	manager_id int, city varchar, state	varchar, country varchar);
 
 --1) 
select * from employee;

--2)
select * from customer where state = 'Nevada';

--3)
select sum(total_sale) total_sales from sales;

--4)
select * from  product where price > 100;

--5)
select first_name || ' ' || last_name as full_name, salary from employee;

--6)
insert into product values (201,'special','book',200, 10, 20, 30, 'true','21-04-16','2025-09-20');

--7)
update orders set status ='Completed' where order_id = 1;

--8)
delete from customer where customer_id = 2;


--9)Write a query to get total sales amount grouped by salesperson.
--select salesperson_id, sum(total_sale) as sales_amount from sales group by salesperson_id;

--10)Join the sales and products table and show product name with sales quantity.
select product_name, quantity from product p join sales s on p.product_id = s.sale_id;

--11)Get the top 5 products by total sales.
select product_name, total_sale from product p join sales s on p.product_id = s.sale_id 
ORDER BY total_sale desc
LIMIT 5;

--12)How do you get all orders placed after '2023-01-01'?
select * from orders where order_date > '2023-01-01';

--13)Write a query to find employees who manage other employee
select first_name||' '|| last_name as full_name from employee where employee_id in(select manager_id from employee);

-- --14)Retrieve customer details with their latest order date.
-- select c.* , max(order_date) from customer c join orders o 
-- on c.customer_id = o.customer_id group by c.customer_id, o.order_id;


--15)Write a query to calculate total revenue grouped by product category.
select p.category, sum(o.total_amount) from product p join sales s 
on p.product_id = s.product_id  join customer c 
on s.customer_id = c.customer_id join orders o
on c.customer_id = o.customer_id
group by p.category;

	
--16)How to find products that are discontinued and have stock quantity > 0?
select * from  product where discontinued = true and stock_quantity > 0;

--17)Write a query to show customers along with total amount they have spent.
select first_name||' '|| last_name, sum(total_amount) from customer c join orders o 
on c.customer_id = o.customer_id  group by c.customer_id;

--18)Using a join, display all orders with corresponding salesperson details. 
select o.*, salesperson_id from product p join sales s 
on p.product_id = s.product_id  join customers c 
on s.customer_id = c.customer_id join orders o
on c.customer_id = o.customer_id
group by salesperson_id, o.order_id;

--19)Find sales with a discount greater than 0.15 and sort by total_sale descending. 
select * from sales where discount > 0.15 order by total_sale desc;

--20)Write a query to find the average salary of employees per department.
select department, avg(salary) from employee group by department;

--21)Write a query to find the region that generated the highest total sales.
select region, Sum(total_sale) sales from sales group by region order by sales desc limit 1;

--22)Find all customers who have placed orders but have no sales recorded in the sales table.
select distinct c.customer_id, first_name||' '||last_name from customer c join orders o
on c.customer_id = o.customer_id left join sales s on c.customer_id = s.customer_id 
where s.customer_id is null
&
select customer_id,  first_name||' '||last_name from customer where customer_id in(select customer_id from orders
except
select customer_id from sales);

--23)Write a subquery to find products that have never been sold.
select product_name from product where product_id not in
(select product_id from sales);

--24) How would you optimize a slow query joining customers and sales on customer_id?
create index idx_sales_customer_id on sales(customer_id)
create index idx_customers_customer_id on customer(customer_id);

-- 25)Write a window function query to rank salespersons based on total sales amount. 
with SalesSummary as (select salesperson_id, sum(total_sale) as  sales_amount from sales group by salesperson_id)
select salesperson_id, sales_amount, rank() over (order by sales_amount desc) as sales_rank from SalesSummary;






