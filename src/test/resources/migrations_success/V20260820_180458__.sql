DROP DATABASE IF EXISTS enterprise_db;

CREATE DATABASE enterprise_db;

DROP ROLE IF EXISTS migration_admin;

CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS report_user;

CREATE ROLE report_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;

DROP TABLE IF EXISTS shipment_items CASCADE;

DROP TABLE IF EXISTS shipments CASCADE;

DROP TABLE IF EXISTS order_items CASCADE;

DROP TABLE IF EXISTS orders CASCADE;

DROP TABLE IF EXISTS products CASCADE;

DROP TABLE IF EXISTS categories CASCADE;

DROP TABLE IF EXISTS employees CASCADE;

DROP TABLE IF EXISTS customers CASCADE;

DROP TABLE IF EXISTS addresses CASCADE;

CREATE TABLE addresses (
    address_id SERIAL PRIMARY KEY,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_id INT REFERENCES addresses(address_id),
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    department VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address_id INT REFERENCES addresses(address_id),
    billing_address_id INT REFERENCES addresses(address_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    shipper_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    delivery_date TIMESTAMP WITH TIME ZONE,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INT REFERENCES shipments(shipment_id),
    order_item_id INT REFERENCES order_items(order_item_id),
    quantity INT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE enterprise_db TO app_user;

GRANT CONNECT ON DATABASE enterprise_db TO report_user;

GRANT USAGE ON SCHEMA public TO app_user;

GRANT USAGE ON SCHEMA public TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO addresses (street, city, state, postal_code, country) VALUES
('123 Main St', 'Springfield', 'IL', '62701', 'USA'),
('456 Market St', 'Chicago', 'IL', '60601', 'USA'),
('789 Broad St', 'New York', 'NY', '10001', 'USA'),
('321 High St', 'Boston', 'MA', '02108', 'USA'),
('654 Pine St', 'Seattle', 'WA', '98101', 'USA');

INSERT INTO customers (first_name, last_name, email, phone, address_id, is_active, loyalty_points) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', 1, TRUE, 150),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 2, TRUE, 300),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0300', 3, FALSE, 50),
('Alice', 'Brown', 'alice.brown@example.com', '555-0400', 4, TRUE, 500),
('Charlie', 'Davis', 'charlie.davis@example.com', '555-0500', 5, TRUE, 120);

INSERT INTO employees (first_name, last_name, email, manager_id, department, hire_date, salary) VALUES
('Supervisor', 'Manager', 'super.manager@example.com', NULL, 'Executive', '2015-01-10', 120000.00),
('Sales', 'Lead', 'sales.lead@example.com', 1, 'Sales', '2018-05-15', 85000.00),
('Support', 'Agent', 'support.agent@example.com', 1, 'Support', '2020-03-20', 55000.00);

INSERT INTO categories (category_name, parent_category_id, description) VALUES
('Electronics', NULL, 'Electronic devices and accessories'),
('Computers', 1, 'Computers, laptops, and parts'),
('Smartphones', 1, 'Mobile phones and accessories'),
('Home Appliances', NULL, 'Appliances for home use');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, discontinued, sku, weight_kg) VALUES
('Laptop Pro 15', 2, 1200.00, 45, FALSE, 'ELEC-LAP-015', 1.850),
('Wireless Mouse', 2, 25.50, 200, FALSE, 'ELEC-SND-002', 0.120),
('Smartphone X', 3, 799.99, 120, FALSE, 'ELEC-PHN-010', 0.200),
('Mechanical Keyboard', 2, 89.99, 75, FALSE, 'ELEC-KEY-005', 0.950),
('Coffee Maker', 4, 49.99, 60, FALSE, 'HOME-COF-001', 2.500);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, status, total_amount, shipping_address_id, billing_address_id) VALUES
(1, 2, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '1 day', 'Shipped', 1225.50, 1, 1),
(2, 2, CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP, NULL, 'Processing', 89.99, 2, 2),
(3, 3, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '7 days', CURRENT_TIMESTAMP - INTERVAL '6 days', 'Delivered', 799.99, 3, 3);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 1200.00, 1, 0.00),
(1, 2, 25.50, 1, 0.00),
(2, 4, 89.99, 1, 0.00),
(3, 3, 799.99, 1, 0.05);

INSERT INTO shipments (order_id, shipper_name, tracking_number, shipped_date, delivery_date, freight_charge) VALUES
(1, 'FastShip Logistics', 'TRK123456789', CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP, 15.00),
(3, 'Global Cargo', 'TRK987654321', CURRENT_TIMESTAMP - INTERVAL '6 days', CURRENT_TIMESTAMP - INTERVAL '4 days', 25.00);

INSERT INTO shipment_items (shipment_id, order_item_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 1);