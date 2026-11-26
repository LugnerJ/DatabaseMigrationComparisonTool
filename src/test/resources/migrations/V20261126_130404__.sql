DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    sku VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14, 2) DEFAULT 0,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase NUMERIC(12, 2) NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(255),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users, categories, products, orders, order_items TO application_user;
GRANT SELECT ON users, categories, products, orders, order_items, audit_logs TO report_viewer;
INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Devices and Gadgets');
INSERT INTO categories (category_name, description) VALUES ('Books', 'Paper and Digital');
INSERT INTO products (product_name, category_id, unit_price, stock_quantity, sku) VALUES ('Laptop', 1, 999.99, 50, 'EL-LAP-001');
INSERT INTO products (product_name, category_id, unit_price, stock_quantity, sku) VALUES ('Smartphone', 1, 499.99, 100, 'EL-PHN-002');
INSERT INTO products (product_name, category_id, unit_price, stock_quantity, sku) VALUES ('History Book', 2, 25.50, 200, 'BK-HIS-001');
INSERT INTO users (username, email) VALUES ('john_doe', 'john@example.com');
INSERT INTO users (username, email) VALUES ('jane_smith', 'jane@example.com');
INSERT INTO orders (user_id, total_amount, status) VALUES (1, 1025.49, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 3, 1, 25.50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
COMMENT ON TABLE users IS 'Table storing customer account details';
COMMENT ON TABLE products IS 'Central repository for inventory items';
COMMENT ON TABLE orders IS 'Primary transaction record for sales';
COMMENT ON COLUMN users.email IS 'Primary contact email for authentication';
COMMENT ON COLUMN products.sku IS 'Stock Keeping Unit for inventory tracking';
COMMENT ON COLUMN orders.total_amount IS 'Final calculated price including tax and shipping';
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_users_email ON users(email);
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('USER', 1, 'CREATE', 'SYSTEM');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('ORDER', 1, 'INSERT', 'application_user');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('PRODUCT', 3, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('USER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('ORDER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('ORDER_ITEM', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('ORDER_ITEM', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('USER', 1, 'UPDATE', 'system');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('USER', 2, 'UPDATE', 'system');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('PRODUCT', 1, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('PRODUCT', 2, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('PRODUCT', 3, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('CATEGORY', 1, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('CATEGORY', 2, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('USER', 1, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('USER', 2, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('ORDER', 1, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('ORDER_ITEM', 1, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('ORDER_ITEM', 2, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 1, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 2, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 3, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 4, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 5, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 6, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 7, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 8, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 9, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 10, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 11, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 12, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 13, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 14, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 15, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 16, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 17, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 18, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 19, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 20, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 21, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 22, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 23, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 24, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 25, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 26, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 27, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 28, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 29, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 30, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 31, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 32, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 33, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 34, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 35, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 36, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 37, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 38, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 39, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 40, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 41, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 42, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 43, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 44, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 45, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 46, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 47, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 48, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 49, 'DELETE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('LOG', 50, 'DELETE', 'admin')