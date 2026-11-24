DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    internal_notes TEXT
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    manufacturer VARCHAR(255),
    weight_kg DECIMAL(10, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    tracking_number VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE,
    currency VARCHAR(3) DEFAULT 'USD'
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount_applied NUMERIC(15, 2) DEFAULT 0.00,
    line_total NUMERIC(15, 2) NOT NULL,
    warehouse_code VARCHAR(20),
    return_eligible BOOLEAN DEFAULT TRUE,
    tax_code VARCHAR(10)
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO products (sku, name, price, stock_quantity, category) VALUES ('APP-001', 'Smartphone', 799.99, 100, 'Electronics');
INSERT INTO products (sku, name, price, stock_quantity, category) VALUES ('LAP-002', 'Laptop', 1299.50, 50, 'Electronics');
INSERT INTO customers (full_name, email, account_balance) VALUES ('John Doe', 'john@example.com', 100.50);
INSERT INTO customers (full_name, email, account_balance) VALUES ('Jane Smith', 'jane@example.com', 250.75);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'SHIPPED', 799.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 799.99, 799.99);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN fulfillment_center VARCHAR(100);
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE order_items ADD COLUMN inspection_status VARCHAR(20);
ALTER TABLE order_items ADD COLUMN qc_passed BOOLEAN;
COMMIT;
CREATE TABLE inventory_logs (
    id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    change_amount INTEGER,
    reason TEXT,
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(10),
    user_name VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE promotional_codes (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE,
    discount_percent INTEGER,
    expiry_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE support_tickets (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    subject VARCHAR(255),
    priority VARCHAR(20),
    status VARCHAR(20) DEFAULT 'OPEN'
);
CREATE TABLE warehouse_locations (
    id SERIAL PRIMARY KEY,
    code VARCHAR(10) UNIQUE,
    aisle INTEGER,
    shelf INTEGER
);
CREATE TABLE payment_methods (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    type VARCHAR(50),
    card_last_four VARCHAR(4),
    is_default BOOLEAN DEFAULT FALSE
);
CREATE TABLE delivery_services (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    base_rate NUMERIC(10, 2),
    coverage_zone VARCHAR(100)
);
CREATE TABLE return_requests (
    id SERIAL PRIMARY KEY,
    order_id INTEGER,
    reason TEXT,
    refund_amount NUMERIC(10, 2),
    status VARCHAR(20) DEFAULT 'PENDING'
);
CREATE TABLE gift_vouchers (
    id SERIAL PRIMARY KEY,
    voucher_code VARCHAR(20) UNIQUE,
    balance NUMERIC(10, 2),
    purchased_by INTEGER
);
COMMIT;