create table product.orders(
    order_id char(3) primary key,
    id int references product.products(id),
    quantity int,
    total_price numeric
);
insert into product.orders values('101', 1, 2, 2200),(102,2,3,3300), (103,3,5,2500),(104,4,4,1600),(105,1,1,1100);
--
select SUM(o.total_price) as total_price, SUM(o.quantity) as quantity
from product.orders o
group by o.id
having SUM(o.total_price) > 2000
order by total_price desc;
