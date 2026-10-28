DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    performance_score INTEGER
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(30),
    postal_code VARCHAR(15),
    country VARCHAR(50) DEFAULT 'USA',
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    stock_quantity INTEGER NOT NULL,
    weight_kg NUMERIC(6, 2)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.08,
    status VARCHAR(50) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

INSERT INTO departments (dept_id, name, manager_name, budget) VALUES 
(1, 'Engineering', 'Alice Smith', 1500000.00),
(2, 'Sales', 'Bob Jones', 800000.00),
(3, 'Marketing', 'Charlie Brown', 600000.00),
(4, 'Human Resources', 'Diana Prince', 300000.00),
(5, 'Finance', 'Ethan Hunt', 1200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, performance_score)
SELECT 
    gs.id AS emp_id,
    CASE (gs.id % 5)
        WHEN 0 THEN 'John'
        WHEN 1 THEN 'Jane'
        WHEN 2 THEN 'Michael'
        WHEN 3 THEN 'Sarah'
        ELSE 'David'
    END AS first_name,
    CASE (gs.id % 7)
        WHEN 0 THEN 'Doe'
        WHEN 1 THEN 'Smith'
        WHEN 2 THEN 'Johnson'
        WHEN 3 THEN 'Williams'
        WHEN 4 THEN 'Brown'
        WHEN 5 THEN 'Davis'
        ELSE 'Miller'
    END AS last_name,
    LOWER(
        CASE (gs.id % 5)
            WHEN 0 THEN 'john'
            WHEN 1 THEN 'jane'
            WHEN 2 THEN 'michael'
            WHEN 3 THEN 'sarah'
            ELSE 'david'
        END || '.' || 
        CASE (gs.id % 7)
            WHEN 0 THEN 'doe'
            WHEN 1 THEN 'smith'
            WHEN 2 THEN 'johnson'
            WHEN 3 THEN 'williams'
            WHEN 4 THEN 'brown'
            WHEN 5 THEN 'davis'
            ELSE 'miller'
        END || gs.id || '@company.internal'
    ) AS email,
    (40000.00 + (gs.id * 150.75) + (CASE WHEN gs.id % 3 = 0 THEN 5000.00 ELSE 0.00 END)) AS salary,
    CAST('2018-01-01'::date + (gs.id * 5 || ' days')::interval AS DATE) AS hire_date,
    (1 + (gs.id % 5)) AS dept_id,
    (1 + (gs.id % 5)) * 2 AS performance_score
FROM generate_series(1, 100) AS gs(id);

INSERT INTO categories (category_id, name, description) VALUES 
(1, 'Electronics', 'Devices, gadgets, and hardware components'),
(2, 'Books', 'Physical and electronic books across genres'),
(3, 'Clothing', 'Apparel, footwear, and accessories'),
(4, 'Home & Kitchen', 'Furniture, appliances, and decor items'),
(5, 'Sports & Outdoors', 'Gear and clothing for athletics and outdoor activities');

INSERT INTO customers (customer_id, first_name, last_name, email, phone, postal_code, country, loyalty_points)
SELECT 
    gs.id AS customer_id,
    CASE (gs.id % 6)
        WHEN 0 THEN 'Robert'
        WHEN 1 THEN 'Emily'
        WHEN 2 THEN 'William'
        WHEN 3 THEN 'Olivia'
        WHEN 4 THEN 'James'
        ELSE 'Sophia'
    END AS first_name,
    CASE (gs.id % 8)
        WHEN 0 THEN 'Wilson'
        WHEN 1 THEN 'Taylor'
        WHEN 2 THEN 'Thomas'
        WHEN 3 THEN 'Moore'
        WHEN 4 THEN 'Jackson'
        WHEN 5 THEN 'Martin'
        WHEN 6 THEN 'Lee'
        ELSE 'Perez'
    END AS last_name,
    LOWER(
        CASE (gs.id % 6)
            WHEN 0 THEN 'robert'
            WHEN 1 THEN 'emily'
            WHEN 2 THEN 'william'
            WHEN 3 THEN 'olivia'
            WHEN 4 THEN 'james'
            ELSE 'sophia'
        END || '.' || 
        CASE (gs.id % 8)
            WHEN 0 THEN 'wilson'
            WHEN 1 THEN 'taylor'
            WHEN 2 THEN 'thomas'
            WHEN 3 THEN 'moore'
            WHEN 4 THEN 'jackson'
            WHEN 5 THEN 'martin'
            WHEN 6 THEN 'lee'
            ELSE 'perez'
        END || gs.id || '@external.com'
    ) AS email,
    '+1-555-' || LPAD((1000 + gs.id)::text, 4, '0') AS phone,
    LPAD((10000 + gs.id * 37)::text, 5, '0') AS postal_code,
    CASE WHEN gs.id % 10 = 0 THEN 'Canada' WHEN gs.id % 10 = 1 THEN 'UK' ELSE 'USA' END AS country,
    (gs.id * 12) % 500 AS loyalty_points
FROM generate_series(1, 150) AS gs(id);

INSERT INTO products (product_id, name, description, price, cost_price, category_id, stock_quantity, weight_kg)
SELECT 
    gs.id AS product_id,
    'Product ' || UPPER(SUBSTRING(MD5(gs.id::text) FROM 1 FOR 5)) AS name,
    'This is a detailed description for product number ' || gs.id || ' categorized under group ' || (1 + (gs.id % 5)) AS description,
    (15.99 + (gs.id * 2.45)) AS price,
    (7.50 + (gs.id * 1.15)) AS cost_price,
    (1 + (gs.id % 5)) AS category_id,
    (10 + (gs.id * 7) % 200) AS stock_quantity,
    (0.5 + (gs.id * 0.12) % 15.0) AS weight_kg
FROM generate_series(1, 120) AS gs(id);

INSERT INTO orders (order_id, customer_id, order_date, shipping_cost, tax_rate, status)
SELECT 
    gs.id AS order_id,
    (1 + (gs.id * 17) % 150) AS customer_id,
    TIMESTAMP '2023-01-01 09:00:00' + (gs.id * 6 || ' hours')::interval AS order_date,
    (5.00 + (gs.id * 0.35) % 25.00) AS shipping_cost,
    CASE WHEN gs.id % 3 = 0 THEN 0.05 WHEN gs.id % 3 = 1 THEN 0.08 ELSE 0.10 END AS tax_rate,
    CASE (gs.id % 4)
        WHEN 0 THEN 'Shipped'
        WHEN 1 THEN 'Processing'
        WHEN 2 THEN 'Delivered'
        ELSE 'Cancelled'
    END AS status
FROM generate_series(1, 250) AS gs(id);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount)
SELECT 
    gs.id AS order_item_id,
    (1 + (gs.id % 250)) AS order_id,
    (1 + (gs.id * 11) % 120) AS product_id,
    (1 + (gs.id * 3) % 10) AS quantity,
    (15.99 + ((1 + (gs.id * 11) % 120) * 2.45)) AS unit_price,
    CASE WHEN gs.id % 5 = 0 THEN 0.05 WHEN gs.id % 8 = 0 THEN 0.10 ELSE 0.00 END AS discount
FROM generate_series(1, 500) AS gs(id);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE products ADD COLUMN sku_code VARCHAR(30);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT SELECT ON orders, order_items, products TO reporting_user;
REVOKE ALL ON employees FROM reporting_user;