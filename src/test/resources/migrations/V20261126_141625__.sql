DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    total_spent NUMERIC(12, 2) DEFAULT 0,
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    description TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    total_amount NUMERIC(12, 2) NOT NULL
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);
INSERT INTO categories (name) VALUES ('Electronics');
INSERT INTO categories (name) VALUES ('Books');
INSERT INTO categories (name) VALUES ('Home');
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (1, 'Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (1, 'Mouse', 'MOU-002', 25.50, 200);
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (2, 'SQL Guide', 'BK-999', 45.00, 100);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.50, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.50);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_item_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_user;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tracking_number VARCHAR(100);
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'INSERT', 'admin', 'New customer registered');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'UPDATE', 'admin', 'Updated laptop price');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('orders', 'INSERT', 'system', 'Automated order processing');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'DELETE', 'admin', 'Removed obsolete items');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'UPDATE', 'system', 'Updated points');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('orders', 'UPDATE', 'admin', 'Marked as shipped');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('categories', 'INSERT', 'admin', 'Created new category');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('order_items', 'INSERT', 'app_user', 'Added item to cart');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'INSERT', 'admin', 'Imported data');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'UPDATE', 'system', 'Refreshed stock levels');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('orders', 'DELETE', 'admin', 'Cancelled order');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('categories', 'UPDATE', 'admin', 'Renamed category');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'UPDATE', 'admin', 'Changed user status');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'INSERT', 'admin', 'Added new product');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('orders', 'INSERT', 'app_user', 'New web order');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('order_items', 'UPDATE', 'system', 'Adjusted item quantity');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'DELETE', 'admin', 'Removed duplicate account');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'UPDATE', 'admin', 'Fixed SKU error');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('orders', 'UPDATE', 'system', 'Updated order date');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('categories', 'DELETE', 'admin', 'Removed inactive category');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'INSERT', 'admin', 'Manual registration');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'INSERT', 'admin', 'Batch load');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('orders', 'INSERT', 'system', 'Refund processing');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('order_items', 'DELETE', 'admin', 'Cleaned up order');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'UPDATE', 'admin', 'Password reset');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'UPDATE', 'system', 'Price synch');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('orders', 'UPDATE', 'admin', 'Added tracking');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('categories', 'INSERT', 'admin', 'New subcategory');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('customers', 'INSERT', 'app_user', 'Mobile sign up');
INSERT INTO audit_logs (table_name, action_type, performed_by, payload) VALUES ('products', 'UPDATE', 'admin', 'Restocked inventory');