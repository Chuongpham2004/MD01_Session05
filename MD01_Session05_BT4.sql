--1
select c.customer_name, orders.order_date, orders.total_price
from customers  c
join orders on c.customer_id = orders.customer_id;
--2
select sum(o.total_price) as total_amount, avg(o.total_price) as average_amount, max(o.total_price) as max_amount, min(o.total_price) as min_amount, count(o.order_id) as order_count
from orders o
--3
select c.city, sum(orders.total_price) as total_amount
from customers c
join orders on c.customer_id = orders.customer_id
group by c.city
having sum(orders.total_price) > 10000;
--4
select c.customer_name, orders.order_date, order_items.quantity, order_items.price, products.product_name
from customers c
join orders on c.customer_id = orders.customer_id
join order_items on orders.order_id = order_items.order_id
join products on order_items.product_id = products.product_id;
--5
select c.customer_name, c.customer_id
from customers c where c.customer_id = (select c.customer_id from customers c join orders on orders.customer_id = c.customer_id group by c.customer_id order by sum(orders.total_price) desc limit 1);
--6 Hien thi danh sach tat ca thanh pho co khach hang hoac co don hang
select c.city
from customers c
union
select c.city
from customers c
join orders on c.customer_id = orders.customer_id;
--7
select c.city
from customers c
intersect
select c.city
from customers c
join orders on c.customer_id = orders.customer_id;


