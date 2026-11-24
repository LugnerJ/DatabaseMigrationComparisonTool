DROP USER IF EXISTS migration_user_a;
DROP USER IF EXISTS migration_user_b;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE USER migration_user_a WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_b WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2) GENERATED ALWAYS AS ((quantity * unit_price) * (1.0 - (discount_percentage / 100.0))) STORED
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSON DEFAULT '{}'::json
);

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_user_a;
GRANT SELECT, INSERT ON audit_logs TO migration_user_a;

GRANT SELECT ON customers TO migration_user_b;
GRANT SELECT ON categories TO migration_user_b;
GRANT SELECT ON products TO migration_user_b;
GRANT SELECT ON orders TO migration_user_b;
GRANT SELECT ON order_items TO migration_user_b;
GRANT SELECT ON audit_logs TO migration_user_b;

REVOKE DELETE ON customers FROM migration_user_b;
REVOKE DELETE ON orders FROM migration_user_b;

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, metadata) VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 5000.00, '{"tier": "gold", "preferences": {"newsletter": true}}'::json),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', 7500.00, '{"tier": "platinum", "preferences": {"newsletter": false}}'::json),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', 2500.00, '{"tier": "silver", "preferences": {"newsletter": true}}'::json);

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Books', 'Physical and electronic books'),
('Home & Kitchen', 'Appliances and tools for home and kitchen');

INSERT INTO products (sku, product_name, category_id, unit_price, units_in_stock, attributes) VALUES 
('ELEC-001', 'Wireless Mouse', 1, 29.99, 150, '{"color": "black", "wireless": true, "battery": "AA"}'::json),
('ELEC-002', 'Mechanical Keyboard', 1, 89.99, 75, '{"color": "rgb", "switches": "blue"}'::json),
('BOOK-001', 'SQL Database Design Guide', 2, 45.50, 40, '{"pages": 350, "format": "paperback"}'::json),
('HOME-001', 'Espresso Machine', 3, 299.99, 15, '{"pressure": "15bar", "color": "silver"}'::json);

INSERT INTO orders (customer_id, shipping_address, billing_address, shipping_cost, tax_amount, status) VALUES 
(1, '123 Elm St, Cityville', '123 Elm St, Cityville', 5.00, 2.50, 'COMPLETED'),
(2, '456 Oak Ave, Townsville', '456 Oak Ave, Townsville', 12.00, 7.20, 'PROCESSING'),
(3, '789 Pine Rd, Villagetown', '789 Pine Rd, Villagetown', 0.00, 1.50, 'PENDING');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage) VALUES 
(1, 1, 2, 29.99, 0.00),
(1, 3, 1, 45.50, 10.00),
(2, 2, 1, 89.99, 5.00),
(2, 4, 1, 299.99, 0.00),
(3, 1, 1, 29.99, 0.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, payload) VALUES 
('customers', 'INSERT', 1, '{"email": "john.doe@example.com"}'::json),
('customers', 'INSERT', 2, '{"email": "jane.smith@example.com"}'::json),
('products', 'INSERT', 1, '{"sku": "ELEC-001"}'::json);

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_logs