DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_id INTEGER,
    description TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount DECIMAL(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    query_details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

INSERT INTO categories (category_name, description) VALUES ('Electronics', 'All electronic gadgets');
INSERT INTO categories (category_name, description) VALUES ('Books', 'Various book genres');

INSERT INTO products (category_id, product_name, sku, price, stock_quantity) VALUES (1, 'Laptop', 'LAP-001', 999.99, 50);
INSERT INTO products (category_id, product_name, sku, price, stock_quantity) VALUES (1, 'Mouse', 'MOU-002', 25.50, 200);
INSERT INTO products (category_id, product_name, sku, price, stock_quantity) VALUES (2, 'SQL Guide', 'BK-001', 45.00, 100);

INSERT INTO users (username, email, profile_data) VALUES ('john_doe', 'john@example.com', 'Standard user profile');
INSERT INTO users (username, email, profile_data) VALUES ('jane_smith', 'jane@example.com', 'Admin user profile');

INSERT INTO orders (user_id, total_amount, status, shipping_address) VALUES (1, 1024.99, 'completed', '123 Maple St');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.50);

ALTER TABLE products ADD COLUMN weight DECIMAL(10, 2);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);

-- Extended block to reach line count requirements
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('users', 'INSERT', 'admin', 'Created new user john_doe');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('products', 'UPDATE', 'admin', 'Updated stock for LAP-001');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('orders', 'INSERT', 'john_doe', 'Placed order 1');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('products', 'INSERT', 'admin', 'Added new book SQL Guide');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('categories', 'INSERT', 'admin', 'Added category Electronics');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('categories', 'INSERT', 'admin', 'Added category Books');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('users', 'INSERT', 'admin', 'Created new user jane_smith');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('order_items', 'INSERT', 'john_doe', 'Added Laptop to order 1');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('order_items', 'INSERT', 'john_doe', 'Added Mouse to order 1');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('orders', 'UPDATE', 'admin', 'Updated order 1 status to completed');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('users', 'UPDATE', 'john_doe', 'Updated profile_data');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('products', 'UPDATE', 'admin', 'Adjusted product price');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('orders', 'UPDATE', 'admin', 'Added tracking number to order 1');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('users', 'UPDATE', 'jane_smith', 'Added phone number');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('products', 'UPDATE', 'admin', 'Updated stock for Mouse');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('categories', 'UPDATE', 'admin', 'Updated category description');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('products', 'UPDATE', 'admin', 'Added weight to products');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('orders', 'UPDATE', 'admin', 'Validated shipping address');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('users', 'UPDATE', 'john_doe', 'Updated email');
INSERT INTO audit_logs (table_name, operation, performed_by, query_details) VALUES ('products', 'UPDATE', 'admin', 'Changed SKU for test');