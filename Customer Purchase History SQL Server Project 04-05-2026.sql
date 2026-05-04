select *
from customers;

select *
from orders;

select *
from products;

--- Q1). Total Orders placed per customers.
select c.customer_id, COUNT(o.order_id) as Total_Count
from customers c
join
orders o
on c.customer_id = o.customer_id
group by
c.customer_id;

--- Q2). Total Quantity purchased per customer.
select c.customer_id, sum(o.quantity) as Total_Quantity
from customers c
join
orders o
on c.customer_id = o.customer_id
group by
c.customer_id;

--- Q3). Total Revenue per Customer.   (Revenue = Quantity + Unit_Price)
select c.customer_id, CONCAT(c.first_name, ' ',c.last_name)as Full_Name, SUM(o.quantity * p.unit_price) as Total_Revenue
from customers c
join
orders o
on c.customer_id = o.customer_id
join
products p
on o.product_id = p.product_id
group by
c.customer_id,
c.first_name,
c.last_name
order by
Total_Revenue desc;

--- Q4). Monthly Reveune Trend.
select FORMAT(c.create_at, 'MM-yyyy') as Month_Name, sum(o.quantity * p.unit_price) as Total_Revenue
from customers c
join
orders o
on c.customer_id = o.customer_id
join
products p
on o.product_id = p.product_id
group by
FORMAT(c.create_at, 'MM-yyyy');

--- Q5). Top Selling Product.
select Top 5 p.product_name, SUM(o.quantity) as Unit_Sold
from products p
join
orders o
on p.product_id = o.product_id
group by
p.product_name
order by
Unit_Sold;

with TopProduct as
(
	select  p.product_name, SUM(o.quantity) as Total_Selling_Price,
			ROW_NUMBER() over(order by sum(o.quantity) desc) as Rnk
			from products p
			join
			orders o
			on p.product_id = o.product_id
			group by
			 p.product_name
			)
select product_name, Total_Selling_Price
from TopProduct
where Rnk <=5;

--- Q6). Products were never ordered.
select p.product_name, o.order_id
from products p
left join
orders o
on p.product_id = o.product_id
where o.order_id is null;

--- Q7). Average Basket Size per Customer. 
select customer_id, AVG(Quantity) as Average_Quantity
from orders
group by
customer_id
order by Average_Quantity desc;

--- Q8). Total Revenue By Product Category.
select p.category, sum(p.unit_price * o.quantity) as Total_Reveune
from products p
join
orders o
on p.product_id = o.product_id
group by
p.category
order by 
Total_Reveune desc;

--- Q9). Daily orders and Reveune for a given week (2024-06-07) to (2024-06-13)
select o.order_date, count(*) as Orders, sum(o.quantity * p.unit_price) as Total_Reveune
from orders o
join
products p
on o.product_id = p.product_id
where o.order_date between '2024-06-07' and '2024-06-13'
group by
o.order_date;

--- Q10). Average Order Value.
select cast(sum(o.quantity * p.unit_price) * 1.0  / count(distinct o.order_id) as decimal(10,2) )as Average_Order_Value
from orders o
join
products p
on o.product_id = p.product_id;

SELECT 
    cast(SUM(o.quantity * p.unit_price) * 1.0 
    / COUNT(DISTINCT o.order_id) as decimal(10,2)) AS Avg_Order_Value
FROM orders o
JOIN products p
    ON o.product_id = p.product_id;



