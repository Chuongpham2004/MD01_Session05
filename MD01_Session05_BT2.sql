-- Viet truy van con de tim san pham co doanh thu cao nhat trong bang orders
select o.id
from product.orders o
group by o.id
order by sum(o.total_price) desc
limit 1;
--
select p.category, sum(product.orders.total_price) as "tong doanh thu"
from product.products p
inner join product.orders on p.id = product.orders.id
group by p.category;

-- Tập 1: Category của các sản phẩm bán chạy nhất (ví dụ dựa trên số lượng - quantity)
SELECT p.category
FROM product.products p
         JOIN product.orders o ON p.id = o.id
GROUP BY p.category, p.id
HAVING SUM(o.quantity) = (
    SELECT MAX(total_qty)
    FROM (SELECT SUM(quantity) as total_qty FROM product.orders GROUP BY id) as sub
)

INTERSECT

-- Tập 2: Category có tổng doanh thu lớn hơn 3000
SELECT p.category
FROM product.products p
         JOIN product.orders o ON p.id = o.id
GROUP BY p.category
HAVING SUM(o.total_price) > 3000;

