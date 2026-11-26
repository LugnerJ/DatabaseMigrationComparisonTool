DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INTEGER DEFAULT 0
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(10, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON categories TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT INSERT ON audit_logs TO service_user;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Physical and digital books');
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'LAP-001', 'Laptop Pro', 1200.00, 50);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'PHN-002', 'Smartphone', 800.00, 100);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (2, 'BK-001', 'Database Design', 45.00, 200);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (1, 1245.00, 'shipped', '123 Maple St');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 3, 1, 45.00);
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('orders', 'INSERT', 'admin', 'Created order 1');
ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_grams NUMERIC(10, 2);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS display_order INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tracking_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INTEGER DEFAULT 1;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS parent_id INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS tax_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_months INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS slug VARCHAR(255);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_method VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE products ADD COLUMN IF NOT EXISTS reorder_level INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS icon_path VARCHAR(500);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warehouse_location VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_code INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS meta_title VARCHAR(255);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS discount_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_duration_ms INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimensions_cm VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS meta_description TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS fulfillment_center_id INTEGER;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warranty_start_date DATE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_contact_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS address_line_2 VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS keywords TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS serial_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_path VARCHAR(500);
ALTER TABLE products ADD COLUMN IF NOT EXISTS assembly_required BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS banner_image_url VARCHAR(500);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS expected_delivery_date DATE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS batch_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS correlation_id UUID;
ALTER TABLE products ADD COLUMN IF NOT EXISTS material_composition TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS cancellation_reason TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS shelf_life_days INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_version VARCHAR(50);