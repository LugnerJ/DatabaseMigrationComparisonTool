DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS stores CASCADE;

CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,
    store_code VARCHAR(50) NOT NULL UNIQUE,
    store_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,
    region VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    store_id INT REFERENCES stores(store_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_rate NUMERIC(4, 2) DEFAULT 0.00,
    job_title VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(30),
    birth_date DATE,
    loyalty_tier VARCHAR(20) DEFAULT 'BRONZE',
    total_spent NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(60) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    weight_kg NUMERIC(6, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    store_id INT REFERENCES stores(store_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    payment_method VARCHAR(30) NOT NULL,
    shipping_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    ordered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    delivered_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(8, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    target_id INT,
    old_data TEXT,
    new_data TEXT,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO stores (store_code, store_name, country, region, is_active) VALUES
('STR-001', 'Downtown Flagship', 'USA', 'North', TRUE),
('STR-002', 'Westside Mall', 'USA', 'West', TRUE),
('STR-003', 'Metro Central', 'Canada', 'Ontario', TRUE);

INSERT INTO employees (store_id, first_name, last_name, email, hire_date, salary, commission_rate, job_title) VALUES
(1, 'Alice', 'Smith', 'alice.smith@store.com', '2021-03-15', 65000.00, 0.05, 'Store Manager'),
(1, 'Bob', 'Jones', 'bob.jones@store.com', '2022-06-01', 45000.00, 0.08, 'Sales Associate'),
(2, 'Charlie', 'Brown', 'charlie.brown@store.com', '2020-11-20', 70000.00, 0.04, 'Store Manager');

INSERT INTO customers (first_name, last_name, email, phone, birth_date, loyalty_tier, total_spent) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0101', '1985-04-12', 'SILVER', 1250.50),
('Jane', 'Roe', 'jane.roe@example.com', '555-0202', '1990-09-23', 'GOLD', 4500.00),
('Acme', 'Corp', 'acme.corp@example.com', '555-0303', '1975-01-01', 'PLATINUM', 15200.75);

INSERT INTO categories (parent_category_id, category_name, description, is_featured) VALUES
(NULL, 'Electronics', 'Electronic devices and gadgets', TRUE),
(1, 'Computers', 'Laptops, desktops and accessories', TRUE),
(1, 'Smartphones', 'Mobile phones and wearables', TRUE),
(NULL, 'Furniture', 'Home and office furniture', FALSE);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, stock_quantity, weight_kg, dimensions, is_discontinued) VALUES
(2, 'COMP-LAP-001', 'Pro Laptop 15 inch', 1200.00, 800.00, 45, 1.85, '35x24x2 cm', FALSE),
(2, 'COMP-DES-002', 'Gaming Desktop PC', 1500.00, 1100.00, 20, 12.50, '50x20x45 cm', FALSE),
(3, 'PHN-SMT-003', 'Flagship Smartphone 5G', 999.99, 650.00, 100, 0.18, '15x7x0.8 cm', FALSE),
(4, 'FUR-DESK-004', 'Ergonomic Office Chair', 250.00, 120.00, 35, 14.20, '70x70x110 cm', FALSE);

INSERT INTO orders (customer_id, employee_id, store_id, order_status, payment_method, shipping_address, shipping_cost, discount_amount, subtotal_amount, total_amount, ordered_at, delivered_at) VALUES
(1, 2, 1, 'COMPLETED', 'CREDIT_CARD', '123 Main St, New York, NY', 15.00, 0.00, 1200.00, 1215.00, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '2 days'),
(2, 2, 1, 'PROCESSING', 'PAYPAL', '456 Oak Rd, Brooklyn, NY', 0.00, 50.00, 999.99, 949.99, CURRENT_TIMESTAMP - INTERVAL '1 day', NULL),
(3, 3, 2, 'COMPLETED', 'BANK_TRANSFER', '789 Pine Ave, Seattle, WA', 45.00, 200.00, 1500.00, 1345.00, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '6 days');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_line_amount) VALUES
(1, 1, 1, 1200.00, 0.00, 1200.00),
(2, 3, 1, 999.99, 50.00, 949.99),
(3, 2, 1, 1500.00, 200.00, 1300.00);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_id, old_data, new_data) VALUES
('migration_admin', 'INSERT', 'stores', 1, NULL, '{"store_code": "STR-001", "store_name": "Downtown Flagship"}'),
('migration_admin', 'INSERT', 'products', 1, NULL, '{"sku": "COMP-LAP-001", "product_name": "Pro Laptop 15 inch"}');

SELECT COUNT(*) FROM stores;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_logs;