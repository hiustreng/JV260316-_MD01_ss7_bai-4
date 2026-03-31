CREATE TABLE customer (
                          customer_id SERIAL PRIMARY KEY,
                          full_name VARCHAR(100),
                          region VARCHAR(50)
);
CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT REFERENCES customer(customer_id),
                        total_amount DECIMAL(10,2),
                        order_date DATE,
                        status VARCHAR(20)
);
CREATE TABLE product (
                         product_id SERIAL PRIMARY KEY,
                         name VARCHAR(100),
                         price DECIMAL(10,2),
                         category VARCHAR(50)
);

INSERT INTO customer (full_name, region)
VALUES
    ('Nguyễn Văn A', 'Miền Bắc'),
    ('Trần Thị B', 'Miền Nam'),
    ('Lê Văn C', 'Miền Trung'),
    ('Phạm Văn D', 'Miền Bắc'),
    ('Hoàng Thị E', 'Miền Nam');

INSERT INTO orders (customer_id, total_amount, order_date, status)
VALUES
    (1, 500000, '2024-03-01', 'Completed'),
    (2, 1200000, '2024-03-05', 'Completed'),
    (3, 300000, '2024-03-10', 'Completed'),
    (4, 700000, '2024-03-12', 'Completed'),
    (5, 100000, '2024-03-15', 'Completed');
--1
CREATE VIEW v_revenue_by_region AS
SELECT
    c.region,
    SUM(o.total_amount) AS total_revenue
FROM customer c
         JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region;
--1.a
select *
from v_revenue_by_region
order by total_revenue desc
limit 3;
--2
create or replace view v_revenue_above_avg as
select *
from v_revenue_by_region
where total_revenue > (select avg(total_revenue)from v_revenue_by_region);
