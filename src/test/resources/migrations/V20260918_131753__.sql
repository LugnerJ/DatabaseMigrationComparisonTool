DROP ROLE IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    preferences JSON DEFAULT '{"theme": "light", "notifications": true}'::json,
    CONSTRAINT chk_email_format CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL,
    payment_method VARCHAR(50),
    payment_reference VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(14, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (category_name, description, metadata) 
VALUES 
('Electronics', 'Devices, gadgets, and electronic accessories of all kinds', '{"department": "Tech", "floor": 1}'::json),
('Books', 'Physical and electronic books covering various genres', '{"department": "Literature", "floor": 2}'::json),
('Home & Kitchen', 'Appliances, cookware, and interior decoration items', '{"department": "Household", "floor": 3}'::json);

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, preferences) 
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '1985-04-12', 150, '{"theme": "dark", "notifications": true}'::json),
('Bob', 'Jones', 'bob.jones@example.com', '555-0202', '1990-09-23', 75, '{"theme": "light", "notifications": false}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', '1978-12-01', 320, '{"theme": "dark", "notifications": true}'::json);

INSERT INTO products (category_id, product_name, sku, unit_price, cost_price, stock_quantity, weight_kg, dimensions_cm, attributes) 
VALUES 
(1, 'Wireless Noise-Canceling Headphones', 'ELEC-WH-001', 199.99, 120.00, 45, 0.350, '20x15x8', '{"brand": "AudioTech", "wireless": true}'::json),
(1, 'Ultra HD 4K Smart Monitor 27 inch', 'ELEC-MON-002', 349.99, 250.00, 20, 5.800, '65x40x15', '{"brand": "VisionPro", "resolution": "4K"}'::json),
(2, 'PostgreSQL 16 internals and Advanced SQL', 'BOOK-PG-001', 59.99, 30.00, 100, 1.200, '24x18x4', '{"author": "Database Expert", "pages": 650}'::json),
(3, 'Stainless Steel Precision Coffee Grinder', 'HOME-CF-001', 89.99, 45.00, 60, 1.500, '30x12x12', '{"material": "Stainless Steel", "power": "150W"}'::json);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_cost, total_amount, payment_method, payment_reference) 
VALUES 
(1, 'COMPLETED', '123 Maple Street, Cityville, ST 12345', '123 Maple Street, Cityville, ST 12345', 199.99, 16.00, 5.00, 220.99, 'CREDIT_CARD', 'TXN-99887766'),
(2, 'PROCESSING', '456 Oak Avenue, Townsville, ST 67890', '456 Oak Avenue, Townsville, ST 67890', 59.99, 4.80, 3.50, 68.29, 'PAYPAL', 'PP-11223344');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_line_amount, fulfillment_status) 
VALUES 
(1, 1, 1, 199.99, 0.00, 199.99, 'FULFILLED'),
(2, 3, 1, 59.99, 0.00, 59.99, 'PENDING');

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values, performed_by) 
VALUES 
('products', 1, 'INSERT', NULL, '{"product_name": "Wireless Noise-Canceling Headphones", "sku": "ELEC-WH-001"}'::json, current_user),
('customers', 1, 'INSERT', NULL, '{"email": "alice.smith@example.com", "status": "ACTIVE"}'::json, current_user);