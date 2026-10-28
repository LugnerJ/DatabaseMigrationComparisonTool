DROP ROLE IF EXISTS migration_app_user;
CREATE ROLE migration_app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) CHECK (credit_limit >= 0.00),
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0.00),
    units_in_stock INT NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    discontinued BOOLEAN DEFAULT FALSE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    weight_grams NUMERIC(8, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00)
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changes JSON DEFAULT '{}'::json
);

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Books', 'Paperbacks, hardcovers, and e-books'),
('Home & Kitchen', 'Appliances and tools for domestic use');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, sku, weight_grams) VALUES 
('Wireless Mouse', 1, 29.99, 150, 'ELEC-WMS-001', 120.50),
('Mechanical Keyboard', 1, 89.99, 75, 'ELEC-MKB-002', 850.00),
('SQL in 24 Hours', 2, 39.99, 40, 'BOOK-SQL-001', 450.00),
('Advanced PostgreSQL', 2, 59.99, 30, 'BOOK-PGS-002', 650.00),
('Blender 5000', 3, 129.99, 20, 'HOME-BLN-001', 2500.00);

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, metadata) VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 1000.00, '{"tier": "gold", "newsletter": true}'::json),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 500.00, '{"tier": "silver", "newsletter": false}'::json),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0300', 250.00, '{"tier": "bronze", "newsletter": true}'::json);

INSERT INTO orders (customer_id, order_date, shipped_date, status, shipping_address, billing_address, shipping_cost, tax_amount) VALUES 
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '4 days', 'SHIPPED', '123 Elm St, Cityville', '123 Elm St, Cityville', 5.99, 2.40),
(2, CURRENT_TIMESTAMP - INTERVAL '2 days', NULL, 'PROCESSING', '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 12.50, 7.20),
(3, CURRENT_TIMESTAMP, NULL, 'PENDING', '789 Pine Ave, Villagetown', '789 Pine Ave, Villagetown', 0.00, 1.50);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES 
(1, 1, 1, 29.99, 0.00),
(1, 3, 1, 39.99, 0.10),
(2, 2, 1, 89.99, 0.00),
(2, 5, 1, 129.99, 0.05),
(3, 4, 1, 59.99, 0.00);

INSERT INTO audit_log (table_name, operation, record_id, changes) VALUES 
('customers', 'INSERT', 1, '{"action": "created customer", "status": "success"}'::json),
('products', 'INSERT', 1, '{"action": "added product", "status": "success"}'::json),
('orders', 'INSERT', 1, '{"action": "placed order", "status": "success"}'::json);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_log_table ON audit_log(table_name);