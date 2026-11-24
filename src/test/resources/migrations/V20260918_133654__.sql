DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_read_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INT DEFAULT 0
);

CREATE TABLE employees (
    employee_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manager_id INT REFERENCES employees(employee_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    department VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    freight_charge NUMERIC(8, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_details TEXT
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT CONNECT ON DATABASE postgres TO migration_read_user;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_read_user;

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components for everyday use and industrial application');

INSERT INTO categories (category_name, description) 
VALUES ('Books', 'Paperbacks, hardcovers, e-books, and educational literature across various genres');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points)
VALUES ('John', 'Doe', 'john.doe.migration@example.com', '555-0100', 150);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points)
VALUES ('Jane', 'Smith', 'jane.smith.migration@example.com', '555-0200', 320);

INSERT INTO employees (first_name, last_name, email, salary, department)
VALUES ('Alice', 'Johnson', 'alice.johnson.migration@example.com', 75000.00, 'Sales');

INSERT INTO employees (manager_id, first_name, last_name, email, salary, department)
VALUES (1, 'Bob', 'Brown', 'bob.brown.migration@example.com', 55000.00, 'Sales');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, weight_kg)
VALUES (1, 'Wireless Mouse', 'TECH-WM-001', 29.99, 150, 0.150);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, weight_kg)
VALUES (1, 'Mechanical Keyboard', 'TECH-MK-002', 89.99, 75, 0.950);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, weight_kg)
VALUES (2, 'SQL Performance Tuning Guide', 'BOOK-SQL-99', 45.50, 40, 0.600);

INSERT INTO orders (customer_id, employee_id, status, shipping_address, shipping_city, shipping_postal_code, shipping_country, freight_charge)
VALUES (1, 2, 'Completed', '123 Elm Street', 'Metropolis', '10001', 'USA', 5.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_line_amount)
VALUES (1, 1, 29.99, 2, 0.00, 59.98);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_line_amount)
VALUES (1, 3, 45.50, 1, 0.10, 40.95);

INSERT INTO audit_logs (table_name, action_type, record_id, log_details)
VALUES ('orders', 'INSERT', 1, 'Initial seed order generated successfully during migration process.');

SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_logs