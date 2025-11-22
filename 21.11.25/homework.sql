
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    total NUMERIC(10, 2)
);

INSERT INTO customers (name, city) VALUES
('Иван', 'Москва'),
('Мария', 'СПб'),
('Петр', 'Москва'),
('Анна', 'Екатеринбург');

INSERT INTO orders (customer_id, total) VALUES
(1, 100.00),
(2, 500.00),
(3, 150.00),
(1, 800.00),
(4, 250.00),
(2, 50.00);

SELECT DISTINCT
    c.name,
    c.city
FROM
    customers c
JOIN
    orders o ON c.customer_id = o.customer_id
WHERE
    o.total > (SELECT AVG(total) FROM orders);