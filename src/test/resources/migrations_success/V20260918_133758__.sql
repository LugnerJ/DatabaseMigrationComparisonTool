DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    weight_grams INT,
    dimensions VARCHAR(100),
    is_available BOOLEAN DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    loyalty_points INT DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'ACTIVE',
    preferences JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    notes TEXT,
    placed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_username VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    old_values JSON,
    new_values JSON,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (name, description, is_active) 
VALUES 
('Electronics', 'Devices, gadgets, and electronic components', TRUE),
('Books', 'Physical and educational literature', TRUE),
('Home & Kitchen', 'Appliances and decorative items for households', TRUE);

INSERT INTO products (category_id, sku, title, summary, unit_price, weight_grams, dimensions, is_available, metadata) 
VALUES 
(1, 'ELEC-LAP-001', 'High Performance Laptop', '15-inch display, 16GB RAM, 512GB SSD', 1299.99, 1800, '35x24x2 cm', TRUE, '{"brand": "TechCorp", "warranty_years": 2}'),
(1, 'ELEC-MSE-002', 'Wireless Ergonomic Mouse', 'Optical tracking, rechargeable battery', 49.99, 120, '12x7x4 cm', TRUE, '{"brand": "ErgoWorks", "warranty_years": 1}'),
(2, 'BOOK-SQL-101', 'Mastering PostgreSQL 16', 'Comprehensive guide to advanced database management', 59.99, 850, '24x17x4 cm', TRUE, '{"author": "Database Expert", "pages": 550}');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, quantity_reserved, reorder_threshold, last_restock_date)
VALUES 
(1, 'WH-EAST-01', 45, 2, 10, CURRENT_TIMESTAMP),
(2, 'WH-EAST-01', 150, 10, 25, CURRENT_TIMESTAMP),
(3, 'WH-WEST-02', 80, 5, 15, CURRENT_TIMESTAMP);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, preferences)
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 120, 'ACTIVE', '{"newsletter": true, "theme": "dark"}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 45, 'ACTIVE', '{"newsletter": false, "theme": "light"}');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, notes)
VALUES 
(1, 'COMPLETED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 1349.98, 108.00, 15.00, 0.00, 1472.98, 'Leave at front door'),
(2, 'PROCESSING', '456 Oak Rd, Townsville, ST 67890', '456 Oak Rd, Townsville, ST 67890', 59.99, 4.80, 5.00, 5.00, 64.99, 'Gift wrap requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, fulfillment_status)
VALUES 
(1, 1, 1, 1299.99, 1299.99, 'FULFILLED'),
(1, 2, 1, 49.99, 49.99, 'FULFILLED'),
(2, 3, 1, 59.99, 59.99, 'PROCESSING');

INSERT INTO audit_logs (actor_username, action_type, target_table, target_record_id, old_values, new_values)
VALUES 
('migration_app_user', 'BULK_INSERT', 'categories', 1, NULL, '{"status": "initialized"}'),
('migration_app_user', 'BULK_INSERT', 'products', 1, NULL, '{"status": "initialized"}');