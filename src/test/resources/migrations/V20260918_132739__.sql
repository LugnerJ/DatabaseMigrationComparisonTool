DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INT DEFAULT 0 CHECK (loyalty_points >= 0),
    preferences TEXT,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0.00),
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    is_available BOOLEAN DEFAULT TRUE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE NOT NULL,
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    reorder_threshold INT NOT NULL CHECK (reorder_threshold >= 0),
    warehouse_location VARCHAR(100) NOT NULL,
    last_restocked_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_contact VARCHAR(100)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) NOT NULL,
    product_id INT REFERENCES products(product_id) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences, metadata) 
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 150, '{"theme": "dark", "notifications": true}', '{"tier": "gold"}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 75, '{"theme": "light", "notifications": false}', '{"tier": "silver"}'),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 200, '{"theme": "dark", "notifications": true}', '{"tier": "platinum"}');

INSERT INTO categories (parent_category_id, category_name, description, is_featured, display_order) 
VALUES 
(NULL, 'Electronics', 'Devices, gadgets, and electronic components', TRUE, 1),
(1, 'Computers', 'Laptops, desktops, and accessories', TRUE, 2),
(1, 'Smartphones', 'Mobile phones and wearables', TRUE, 3),
(NULL, 'Books', 'Literature, science, and educational materials', FALSE, 4);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, weight_grams, dimensions, is_available, attributes) 
VALUES 
(2, 'LAP-PRO-15', 'Pro Laptop 15 inch', 1299.99, 950.00, 1800.00, '35x24x2 cm', TRUE, '{"brand": "TechCorp", "processor": "i7"}'),
(2, 'MOU-WIR-01', 'Wireless Mouse', 29.99, 10.00, 120.00, '10x6x4 cm', TRUE, '{"brand": "LogiTech", "dpi": "4000"}'),
(3, 'PHN-FLG-X', 'Flagship Smartphone X', 899.99, 650.00, 170.00, '15x7x0.8 cm', TRUE, '{"brand": "CellInc", "storage": "256GB"}'),
(4, 'BOK-SQL-101', 'Mastering PostgreSQL', 49.99, 20.00, 500.00, '24x18x3 cm', TRUE, '{"author": "DB Expert", "pages": 450}');

INSERT INTO inventory (product_id, stock_quantity, reorder_threshold, warehouse_location, manager_contact) 
VALUES 
(1, 45, 10, 'Warehouse A - Section 3', 'manager.a@example.com'),
(2, 150, 30, 'Warehouse A - Section 1', 'manager.a@example.com'),
(3, 80, 15, 'Warehouse B - Section 2', 'manager.b@example.com'),
(4, 200, 50, 'Warehouse C - Section 4', 'manager.c@example.com');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, shipping_cost, tax_amount, discount_amount, total_amount, internal_notes) 
VALUES 
(1, 'COMPLETED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 15.00, 104.00, 20.00, 1398.99, 'Express shipping requested'),
(2, 'PROCESSING', '456 Oak Rd, Townsville, ST 67890', '456 Oak Rd, Townsville, ST 67890', 5.00, 2.40, 0.00, 37.39, 'Standard processing'),
(3, 'PENDING', '789 Pine Ave, Villageburg, ST 13579', '789 Pine Ave, Villageburg, ST 13579', 0.00, 72.00, 50.00, 921.99, 'High priority customer');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price) 
VALUES 
(1, 1, 1, 1299.99, 20.00, 1279.99),
(1, 2, 1, 29.99, 0.00, 29.99),
(2, 2, 1, 29.99, 0.00, 29.99),
(3, 3, 1, 899.99, 50.00, 849.99),
(3, 4, 1, 49.99, 0.00, 49.99);

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values) 
VALUES 
('customers', 1, 'INSERT', NULL, '{"customer_id": 1, "email": "alice.smith@example.com"}'),
('products', 1, 'INSERT', NULL, '{"product_id": 1, "sku": "LAP-PRO-15"}'),
('orders', 1, 'INSERT', NULL, '{"order_id": 1, "total_amount": 1398.99}');