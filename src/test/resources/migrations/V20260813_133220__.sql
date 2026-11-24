DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    department VARCHAR(50)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    manufacturer VARCHAR(100),
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20),
    total_amount NUMERIC(14, 2),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    tax_amount NUMERIC(12, 2)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0,
    line_total NUMERIC(14, 2)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(10),
    record_id INTEGER,
    changed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    session_id VARCHAR(100),
    ip_address VARCHAR(45)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_write;
GRANT SELECT, INSERT ON audit_logs TO app_user_write;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS priority_level INTEGER;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO products (sku, product_name, price) VALUES ('P001', 'Widget A', 19.99);
INSERT INTO products (sku, product_name, price) VALUES ('P002', 'Widget B', 25.50);

INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('users', 'INSERT', 1, 'system');
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('products', 'INSERT', 1, 'system');
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('products', 'INSERT', 2, 'system');

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);

COMMENT ON TABLE users IS 'Table storing application users';
COMMENT ON TABLE products IS 'Catalog of available products';
COMMENT ON COLUMN products.price IS 'Unit price in USD';
COMMENT ON TABLE orders IS 'Recorded customer orders';
COMMENT ON TABLE audit_logs IS 'System audit trail';

INSERT INTO users (username, email) VALUES ('user1', 'u1@test.com');
INSERT INTO users (username, email) VALUES ('user2', 'u2@test.com');
INSERT INTO users (username, email) VALUES ('user3', 'u3@test.com');
INSERT INTO users (username, email) VALUES ('user4', 'u4@test.com');
INSERT INTO users (username, email) VALUES ('user5', 'u5@test.com');
INSERT INTO products (sku, product_name, price) VALUES ('P003', 'Gadget A', 100.00);
INSERT INTO products (sku, product_name, price) VALUES ('P004', 'Gadget B', 150.00);
INSERT INTO products (sku, product_name, price) VALUES ('P005', 'Gadget C', 200.00);
INSERT INTO products (sku, product_name, price) VALUES ('P006', 'Gadget D', 250.00);
INSERT INTO products (sku, product_name, price) VALUES ('P007', 'Gadget E', 300.00);