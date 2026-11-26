DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences VARCHAR(1000)
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    slug VARCHAR(100) UNIQUE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE,
    price DECIMAL(12, 2),
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    weight DECIMAL(10, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount DECIMAL(15, 2),
    shipping_address VARCHAR(500),
    billing_address VARCHAR(500),
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price DECIMAL(12, 2),
    discount DECIMAL(10, 2),
    tax_amount DECIMAL(10, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INT,
    change_details VARCHAR(2000),
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
INSERT INTO categories (name, description, slug) VALUES ('Electronics', 'Devices and Gadgets', 'electronics');
INSERT INTO categories (name, description, slug) VALUES ('Books', 'Hardcover and Paperbacks', 'books');
INSERT INTO categories (name, description, slug) VALUES ('Home', 'Furniture and Decor', 'home');
INSERT INTO users (username, email, preferences) VALUES ('john_doe', 'john@example.com', 'email_notifications:true');
INSERT INTO users (username, email, preferences) VALUES ('jane_smith', 'jane@example.com', 'email_notifications:false');
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (1, 'Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (1, 'Mouse', 'MOU-001', 25.00, 200);
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (2, 'SQL Guide', 'BK-SQL-01', 45.00, 100);
INSERT INTO orders (user_id, status, total_amount) VALUES (1, 'PENDING', 1225.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.00);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('MIGRATE', 'schema', 'Initial setup and table creation');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('ALTER', 'users', 'Added phone_number column');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('ALTER', 'products', 'Added brand column');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('ALTER', 'orders', 'Added estimated_delivery column');
INSERT INTO products (category_id, name, sku, price, stock_quantity, brand) VALUES (1, 'Monitor', 'MON-001', 300.00, 30, 'Dell');
INSERT INTO products (category_id, name, sku, price, stock_quantity, brand) VALUES (3, 'Chair', 'CHR-001', 150.00, 10, 'IKEA');
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 1;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 2;
INSERT INTO audit_logs (user_id, action_type, table_name, record_id, change_details) VALUES (1, 'UPDATE', 'products', 1, 'Reduced stock by 1');
INSERT INTO audit_logs (user_id, action_type, table_name, record_id, change_details) VALUES (1, 'UPDATE', 'products', 2, 'Reduced stock by 1');
INSERT INTO orders (user_id, status, total_amount, shipping_address) VALUES (2, 'COMPLETED', 45.00, '123 Maple St');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 1, 45.00);
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;
INSERT INTO audit_logs (user_id, action_type, table_name, record_id, change_details) VALUES (2, 'INSERT', 'orders', 2, 'Created new order');
INSERT INTO audit_logs (user_id, action_type, table_name, record_id, change_details) VALUES (2, 'UPDATE', 'products', 3, 'Reduced stock by 1');
INSERT INTO users (username, email, preferences, phone_number) VALUES ('bob_builder', 'bob@example.com', 'theme:dark', '555-0101');
INSERT INTO users (username, email, preferences, phone_number) VALUES ('alice_wonder', 'alice@example.com', 'theme:light', '555-0102');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('INSERT', 'users', 'Added new users');
UPDATE users SET is_active = FALSE WHERE username = 'john_doe';
INSERT INTO audit_logs (user_id, action_type, table_name, record_id, change_details) VALUES (1, 'UPDATE', 'users', 1, 'Deactivated user');
UPDATE products SET price = 35.00 WHERE sku = 'MOU-001';
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('UPDATE', 'products', 'Price increase for Mouse');
INSERT INTO orders (user_id, status, total_amount, shipping_address) VALUES (1, 'CANCELLED', 0.00, '456 Oak Ave');
INSERT INTO audit_logs (user_id, action_type, table_name, record_id, change_details) VALUES (1, 'INSERT', 'orders', 3, 'Created cancelled order');
INSERT INTO categories (name, description, slug) VALUES ('Gaming', 'PC and Console', 'gaming');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('INSERT', 'categories', 'Added Gaming category');
UPDATE products SET category_id = 4 WHERE name = 'Laptop';
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('UPDATE', 'products', 'Moved product to Gaming category');
INSERT INTO products (category_id, name, sku, price, stock_quantity, brand) VALUES (4, 'Controller', 'CON-001', 60.00, 100, 'Sony');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('INSERT', 'products', 'Added Controller');
UPDATE products SET stock_quantity = 0 WHERE stock_quantity < 0;
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('MAINTENANCE', 'products', 'Reset negative stock to zero');
UPDATE orders SET status = 'SHIPPED' WHERE status = 'PENDING' AND order_id = 1;
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('UPDATE', 'orders', 'Status update to SHIPPED');
UPDATE users SET preferences = 'theme:dark;notifications:off' WHERE user_id = 2;
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('UPDATE', 'users', 'Updated user preferences');
INSERT INTO products (category_id, name, sku, price, stock_quantity, brand) VALUES (2, 'History Book', 'BK-HIS-01', 30.00, 50, 'Penguin');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('INSERT', 'products', 'Added History Book');
UPDATE orders SET total_amount = 1260.00 WHERE order_id = 1;
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('UPDATE', 'orders', 'Adjusted order total');
DELETE FROM audit_logs WHERE created_at < CURRENT_DATE - INTERVAL '30 days';
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('MAINTENANCE', 'audit_logs', 'Cleanup old logs');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'jane_smith';
INSERT INTO audit_logs (user_id, action_type, table_name, change_details) VALUES (2, 'UPDATE', 'users', 'Updated login timestamp');
UPDATE products SET is_discontinued = TRUE WHERE sku = 'LAP-001';
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('UPDATE', 'products', 'Discontinued Laptop');
INSERT INTO categories (name, description, slug) VALUES ('Office', 'Supplies', 'office');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('INSERT', 'categories', 'Added Office category');
UPDATE products SET category_id = 5 WHERE name = 'Monitor';
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('UPDATE', 'products', 'Reassigned Monitor to Office');
INSERT INTO audit_logs (action_type, table_name, change_details) VALUES ('COMPLETED', 'migration', 'Finalized batch operations')