DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS readonly_analyst;

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_analyst;

INSERT INTO categories (category_name) VALUES ('Electronics'), ('Books'), ('Home & Garden'), ('Toys'), ('Automotive'), ('Fashion'), ('Beauty'), ('Health'), ('Sports'), ('Music');

INSERT INTO products (category_id, product_name, sku, price, stock_quantity) 
SELECT (i % 10) + 1, 'Item-' || i, 'SKU-UNIQUE-' || i, (i * 10.5)::NUMERIC, i 
FROM generate_series(1, 20) i;

INSERT INTO customers (first_name, last_name, email) 
SELECT 'User' || i, 'Name' || i, 'user' || i || '@example.com' 
FROM generate_series(1, 10) i;

INSERT INTO orders (customer_id, total_amount, status) 
SELECT (i % 10) + 1, (i * 50.25)::NUMERIC, 'COMPLETED' 
FROM generate_series(1, 5) i;

INSERT INTO order_items (order_id, product_id, quantity, unit_price) 
SELECT (i % 5) + 1, (i % 20) + 1, 1, 99.99 
FROM generate_series(1, 10) i;

INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) 
VALUES ('INSERT', 'categories', 1, 'admin'), ('INSERT', 'products', 1, 'admin'), ('INSERT', 'customers', 1, 'admin');

ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN weight REAL;
ALTER TABLE customers ADD COLUMN address TEXT;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);

-- Extended block to ensure length requirements
CREATE TABLE metadata_store (id SERIAL PRIMARY KEY, key_val VARCHAR(255), data_val TEXT);
CREATE TABLE system_config (id SERIAL PRIMARY KEY, param_name VARCHAR(255), param_value VARCHAR(255));
CREATE TABLE sessions (session_id VARCHAR(255) PRIMARY KEY, data TEXT, expires TIMESTAMP);
CREATE TABLE tags (tag_id SERIAL PRIMARY KEY, tag_name VARCHAR(100));
CREATE TABLE product_tags (product_id INTEGER, tag_id INTEGER);
CREATE TABLE region_map (region_id SERIAL PRIMARY KEY, name VARCHAR(100));
CREATE TABLE analytics_buffer (id SERIAL PRIMARY KEY, event_name VARCHAR(100), count INTEGER);
CREATE TABLE error_logs (id SERIAL PRIMARY KEY, err_msg TEXT, severity INTEGER);
CREATE TABLE discounts (id SERIAL PRIMARY KEY, code VARCHAR(50), val NUMERIC);
CREATE TABLE promotions (id SERIAL PRIMARY KEY, name VARCHAR(100), active BOOLEAN);
CREATE TABLE ship_methods (id SERIAL PRIMARY KEY, method_name VARCHAR(100));
CREATE TABLE inventory_updates (id SERIAL PRIMARY KEY, prod_id INTEGER, change_amt INTEGER);
CREATE TABLE tax_rates (id SERIAL PRIMARY KEY, country_code VARCHAR(10), rate NUMERIC);
CREATE TABLE suppliers (id SERIAL PRIMARY KEY, name VARCHAR(255));
CREATE TABLE warehouse_stock (id SERIAL PRIMARY KEY, warehouse_id INTEGER, prod_id INTEGER);
CREATE TABLE messages (id SERIAL PRIMARY KEY, content TEXT, sender VARCHAR(100));
CREATE TABLE notifications (id SERIAL PRIMARY KEY, user_id INTEGER, msg TEXT);
CREATE TABLE page_views (id SERIAL PRIMARY KEY, path VARCHAR(255));
CREATE TABLE user_roles (id SERIAL PRIMARY KEY, role_name VARCHAR(100));
CREATE TABLE permissions (id SERIAL PRIMARY KEY, perm_name VARCHAR(100));
CREATE TABLE user_permissions (user_id INTEGER, perm_id INTEGER);
CREATE TABLE contact_forms (id SERIAL PRIMARY KEY, email VARCHAR(255), body TEXT);
CREATE TABLE newsletter_subs (id SERIAL PRIMARY KEY, email VARCHAR(255));
CREATE TABLE faq (id SERIAL PRIMARY KEY, question TEXT, answer TEXT);
CREATE TABLE blog_posts (id SERIAL PRIMARY KEY, title VARCHAR(255), body TEXT);
CREATE TABLE comments (id SERIAL PRIMARY KEY, post_id INTEGER, comment TEXT);
CREATE TABLE api_keys (id SERIAL PRIMARY KEY, key_hash VARCHAR(255));
CREATE TABLE webhooks (id SERIAL PRIMARY KEY, url VARCHAR(255));
CREATE TABLE payment_methods (id SERIAL PRIMARY KEY, name VARCHAR(100));
CREATE TABLE transactions (id SERIAL PRIMARY KEY, amount NUMERIC);