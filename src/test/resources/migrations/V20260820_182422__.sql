DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) CHECK (credit_limit >= 0.00),
    preferences TEXT,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INT NOT NULL CHECK (units_in_stock >= 0),
    reorder_level INT DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(14, 2),
    tracking_number VARCHAR(150)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) NOT NULL,
    product_id INT REFERENCES products(product_id) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount_percentage >= 0.00 AND discount_percentage <= 100.00),
    line_total NUMERIC(14, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json
);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO report_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO report_user;

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES 
('Electronics', 'Devices, gadgets, and electronic components', TRUE, 1),
('Books', 'Paperbacks, hardcovers, and e-books', FALSE, 2),
('Home & Kitchen', 'Appliances, cookware, and home decor', TRUE, 3);

INSERT INTO categories (category_name, parent_category_id, description, is_featured, display_order) 
VALUES 
('Smartphones', 1, 'Mobile phones and accessories', TRUE, 1),
('Laptops', 1, 'Portable computers and workstations', TRUE, 2),
('Fiction', 2, 'Novels and literature', FALSE, 1);

INSERT INTO products (sku, product_name, category_id, unit_price, units_in_stock, weight_kg, dimensions) 
VALUES 
('ELEC-SM-001', 'Galaxy Ultra X', 4, 999.99, 150, 0.200, '15x7x1 cm'),
('ELEC-LP-002', 'DevBook Pro 16', 5, 2499.50, 45, 1.850, '35x24x2 cm'),
('BOOK-FIC-001', 'The Database Odyssey', 6, 29.99, 500, 0.450, '20x13x3 cm'),
('HOME-KT-001', 'AutoBrew Coffee Machine', 3, 149.00, 80, 3.500, '30x20x35 cm');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, preferences, metadata) 
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 5000.00, 'Prefers email notifications', '{"theme": "dark", "newsletter": true}'::json),
('Bob', 'Jones', 'bob.jones@example.com', '555-0202', 2500.50, 'Prefers SMS notifications', '{"theme": "light", "newsletter": false}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 10000.00, 'No specific preferences', '{"theme": "system", "newsletter": true}'::json);

INSERT INTO orders (customer_id, shipping_address, billing_address, shipping_cost, tax_amount, discount_amount, total_amount, tracking_number) 
VALUES 
(1, '123 Maple Street, Cityville', '123 Maple Street, Cityville', 15.00, 80.00, 20.00, 75.00, 'TRK987654321'),
(2, '456 Oak Avenue, Townsville', '456 Oak Avenue, Townsville', 5.00, 12.00, 0.00, 17.00, 'TRK123456789'),
(3, '789 Pine Road, Villageburg', '789 Pine Road, Villageburg', 25.00, 200.00, 50.00, 175.00, 'TRK456789123');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage, line_total) 
VALUES 
(1, 1, 1, 999.99, 0.00, 999.99),
(1, 3, 2, 29.99, 10.00, 53.98),
(2, 3, 1, 29.99, 0.00, 29.99),
(3, 2, 1, 2499.50, 5.00, 2374.53),
(3, 4, 2, 149.00, 0.00, 298.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values) 
VALUES 
('customers', 'INSERT', 1, '{}'::json, '{"customer_id": 1, "email": "alice.smith@example.com"}'::json),
('customers', 'INSERT', 2, '{}'::json, '{"customer_id": 2, "email": "bob.jones@example.com"}'::json),
('products', 'INSERT', 1, '{}'::json, '{"product_id": 1, "sku": "ELEC-SM-001"}'::json);

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_logs;

DROP TABLE IF EXISTS daily_summary;

CREATE TABLE daily_summary (
    summary_id SERIAL PRIMARY KEY,
    report_date DATE NOT NULL UNIQUE,
    total_orders INT DEFAULT 0,
    total_revenue NUMERIC(14, 2) DEFAULT 0.00,
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO daily_summary (report_date, total_orders, total_revenue) 
VALUES 
('2023-10-01', 45, 12500.00),
('2023-10-02', 52, 15400.50),
('2023-10-03', 38, 9800.00);

SELECT * FROM daily_summary