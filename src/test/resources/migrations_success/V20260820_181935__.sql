CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS store_locations CASCADE;
CREATE TABLE store_locations (
    location_id SERIAL PRIMARY KEY,
    store_code VARCHAR(50) UNIQUE NOT NULL,
    country VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    location_id INT REFERENCES store_locations(location_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) CHECK (salary > 0),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    uuid UUID NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE',
    account_balance NUMERIC(10, 2) DEFAULT 0.00,
    preferences JSON,
    birth_date DATE,
    is_subscribed BOOLEAN DEFAULT FALSE,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    weight_grams NUMERIC(8, 2),
    dimensions VARCHAR(100),
    attributes JSON,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    location_id INT REFERENCES store_locations(location_id),
    order_reference VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) NOT NULL DEFAULT 'UNPAID',
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'QUEUED'
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;
INSERT INTO store_locations (store_code, country, city, postal_code, is_active) 
VALUES ('NYC-01', 'United States', 'New York', '10001', TRUE);
INSERT INTO employees (location_id, first_name, last_name, email, hire_date, salary, employment_status)
VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2022-01-15', 75000.00, 'ACTIVE');
INSERT INTO categories (category_name, slug, description, is_featured)
VALUES ('Electronics', 'electronics', 'Devices, gadgets and more', TRUE);
INSERT INTO products (category_id, sku, product_name, description, unit_price, cost_price, stock_quantity, weight_grams)
VALUES (1, 'ELEC-001', 'Super Widget 3000', 'High performance widget for all your needs', 299.99, 150.00, 50, 450.00);
INSERT INTO customers (uuid, first_name, last_name, email, phone_number, loyalty_tier, account_balance, is_subscribed)
VALUES ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Jane', 'Smith', 'jane.smith@example.com', '555-0199', 'GOLD', 100.50, TRUE);
INSERT INTO orders (customer_id, employee_id, location_id, order_reference, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address, payment_method, payment_status)
VALUES (1, 1, 1, 'ORD-2023-0001', 'COMPLETED', 299.99, 24.00, 10.00, 333.99, '123 Main St, New York, NY', '123 Main St, New York, NY', 'CREDIT_CARD', 'PAID');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status)
VALUES (1, 1, 1, 299.99, 0.00, 299.99, 'FULFILLED');
INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values, performed_by)
VALUES ('orders', 1, 'INSERT', NULL, '{"order_reference": "ORD-2023-0001", "total_amount": 333.99}', 'system_migration');
SELECT count(*) FROM store_locations;
SELECT count(*) FROM employees;
SELECT count(*) FROM customers;
SELECT count(*) FROM categories;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;
SELECT count(*) FROM order_items;
SELECT count(*) FROM audit_logs;