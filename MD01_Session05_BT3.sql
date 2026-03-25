create table customers(
    customer_id serial primary key,
    customer_name varchar(255),
    city varchar(100)
);
create table orders(
    order_id char(3) primary key,
    customer_id int,
    foreign key(customer_id) references customers(customer_id),
    order_date date,
    total_price numeric
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price NUMERIC
);

create table order_items(
    item_id serial primary key,
    order_id char(3),
    foreign key (order_id) references orders(order_id),
    product_id int,
    foreign key (product_id) references products(product_id),
    quantity int,
    price numeric
);

INSERT INTO customers (customer_name, city) VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Thị B', 'Đà Nẵng'),
('Lê Văn C', 'Hồ Chí Minh'),
('Phạm Thị D', 'Hà Nội');
INSERT INTO orders (order_id, customer_id, order_date, total_price) VALUES
                                                                                (101, 1, '2024-12-20', 3000),
                                                                                (102, 2, '2025-01-05', 1500),
                                                                                (103, 1, '2025-02-10', 2500),
                                                                                (104, 3, '2025-02-15', 4000),
                                                                                (105, 4, '2025-03-01', 800);
INSERT INTO order_items (item_id, order_id, product_id, quantity, price) VALUES
                                                                                     (1, 101, 1, 2, 1500),
                                                                                     (2, 102, 2, 1, 1500),
                                                                                     (3, 103, 3, 5, 500),
                                                                                     (4, 104, 2, 4, 1000);
INSERT INTO products (product_name, price) VALUES
                                                        ('Sản phẩm A', 1500),
                                                                   ('Sản phẩm B', 1000), -- Lấy giá 1000 làm giá gốc
                                                                   ('Sản phẩm C', 500);

select c.customer_id, sum(o.total_price) as total_revenue
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id
order by total_revenue desc;

select c.customer_id,count(orders.order_id) as order_count
from customers c
join orders on c.customer_id = orders.customer_id
group by c.customer_id
order by order_count desc;

select o.customer_id , sum(o.total_price) as total_revenue
from orders o group by o.customer_id having sum(o.total_price) > (select avg(o.total_price) as doanhthutrungbinh from orders o);

select c.city, sum(orders.total_price) as total_revenue
from customers c
join orders on c.customer_id = orders.customer_id
group by c.city
order by total_revenue desc
limit 1;

select c.customer_name, c.city, sum(order_items.quantity) as total_quantity, sum(orders.total_price) as total_revenue
from customers c
join orders on c.customer_id = orders.customer_id
join order_items on orders.order_id = order_items.order_id
group by c.customer_name, c.city
order by total_revenue desc;