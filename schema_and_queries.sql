CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) DEFAULT 'Tenali'
);

CREATE TABLE bouquets (
    bouquet_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) CHECK (price > 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    bouquet_id INT REFERENCES bouquets(bouquet_id),
    order_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending'
);

INSERT INTO customers VALUES (1, 'Ananya', 'Tenali'), (2, 'Bhavya', 'Guntur');
INSERT INTO bouquets VALUES (101, 'Sunbeam Strip Rose', 599.00), (102, 'Pastel Gift Set', 899.00);
INSERT INTO orders VALUES (5001, 1, 101, '2026-12-30', 'Confirmed');

SELECT o.order_id, c.full_name, b.title, o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN bouquets b ON o.bouquet_id = b.bouquet_id;
