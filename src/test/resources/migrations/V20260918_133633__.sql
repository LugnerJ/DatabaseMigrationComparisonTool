DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_profiles CASCADE;
DROP TABLE IF EXISTS store_users CASCADE;

DROP USER IF EXISTS store_admin;
DROP USER IF EXISTS store_manager;
DROP USER IF EXISTS store_analyst;

CREATE USER store_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER store_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER store_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE store_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INT DEFAULT 0,
    CONSTRAINT fk_customer_user FOREIGN KEY (user_id) REFERENCES store_users(user_id) ON DELETE CASCADE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) UNIQUE NOT NULL,
    parent_category_id INT,
    description TEXT,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    metadata JSON,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14, 2) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customer_profiles(profile_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(14, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    log_details TEXT
);

GRANT CONNECT ON DATABASE postgres TO store_admin;
GRANT CONNECT ON DATABASE postgres TO store_manager;
GRANT CONNECT ON DATABASE postgres TO store_analyst;

GRANT ALL PRIVILEGES ON TABLE store_users TO store_admin;
GRANT ALL PRIVILEGES ON TABLE customer_profiles TO store_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO store_admin;
GRANT ALL PRIVILEGES ON TABLE products TO store_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO store_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO store_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO store_admin;

GRANT USAGE, SELECT ON SEQUENCE store_users_user_id_seq TO store_admin;
GRANT USAGE, SELECT ON SEQUENCE customer_profiles_profile_id_seq TO store_admin;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO store_admin;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO store_admin;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO store_admin;
GRANT USAGE, SELECT ON SEQUENCE order_items_item_id_seq TO store_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO store_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE categories TO store_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO store_manager;
GRANT SELECT, UPDATE ON TABLE orders TO store_manager;
GRANT SELECT, INSERT ON TABLE order_items TO store_manager;
GRANT SELECT, INSERT ON TABLE audit_logs TO store_manager;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO store_manager;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO store_manager;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO store_manager;
GRANT USAGE, SELECT ON SEQUENCE order_items_item_id_seq TO store_manager;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO store_manager;

GRANT SELECT ON TABLE store_users TO store_analyst;
GRANT SELECT ON TABLE customer_profiles TO store_analyst;
GRANT SELECT ON TABLE categories TO store_analyst;
GRANT SELECT ON TABLE products TO store_analyst;
GRANT SELECT ON TABLE orders TO store_analyst;
GRANT SELECT ON TABLE order_items TO store_analyst;
GRANT SELECT ON TABLE audit_logs TO store_analyst;

INSERT INTO store_users (username, email) VALUES ('admin_user', 'admin@store.local');
INSERT INTO store_users (username, email) VALUES ('manager_user', 'manager@store.local');
INSERT INTO store_users (username, email) VALUES ('analyst_user', 'analyst@store.local');

INSERT INTO customer_profiles (user_id, first_name, last_name, phone_number, loyalty_points) 
VALUES (1, 'John', 'Doe', '555-0100', 100);

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic accessories');

INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity, metadata) 
VALUES (1, 'Wireless Mouse', 'EL-MS-001', 29.99, 150, '{"color": "black", "wireless": true}');

INSERT INTO orders (customer_id, total_amount, shipping_address) 
VALUES (1, 29.99, '123 Main Street, Cityville');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) 
VALUES (1, 1, 1, 29.99);

INSERT INTO audit_logs (actor_name, action_type, table_name, log_details) 
VALUES ('admin_user', 'INITIALIZE', 'system', 'Completed initial complex schema setup and user permissions configuration.')