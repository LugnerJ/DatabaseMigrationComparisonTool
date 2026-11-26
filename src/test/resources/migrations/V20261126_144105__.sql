DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    preferences TEXT
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    description TEXT,
    category VARCHAR(100),
    manufacturer VARCHAR(255),
    weight DECIMAL(10, 2),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount DECIMAL(12, 2),
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT,
    is_gift BOOLEAN DEFAULT FALSE,
    currency VARCHAR(10) DEFAULT 'USD'
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_applied DECIMAL(10, 2) DEFAULT 0.00,
    tax_amount DECIMAL(10, 2) DEFAULT 0.00,
    subtotal DECIMAL(12, 2)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    user_id INTEGER,
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    request_id UUID,
    session_id VARCHAR(255)
);
INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@example.com', 'Admin Account');
INSERT INTO users (username, email, profile_data) VALUES ('guest', 'guest@example.com', 'Guest Account');
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Laptop', 'LAP-001', 999.99, 50);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Mouse', 'MOU-001', 25.50, 200);
INSERT INTO orders (user_id, status, total_amount) VALUES (1, 'PENDING', 1025.49);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.50);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN brand_name VARCHAR(255);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN shelf_location VARCHAR(50);
ALTER TABLE products ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE orders ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN fulfillment_center VARCHAR(100);
ALTER TABLE order_items ADD COLUMN warranty_months INTEGER;
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(50);
COMMENT ON TABLE users IS 'Storage for system users';
COMMENT ON TABLE products IS 'Master catalog of items';
COMMENT ON TABLE orders IS 'Primary transaction records';
COMMENT ON TABLE order_items IS 'Line items within orders';
COMMENT ON TABLE audit_logs IS 'System activity and security trail';