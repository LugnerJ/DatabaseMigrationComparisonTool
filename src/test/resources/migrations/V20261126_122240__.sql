DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    region VARCHAR(50),
    membership_level VARCHAR(20)
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(12, 2),
    stock_quantity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    manufacturer VARCHAR(100),
    warranty_period_months INTEGER
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(12, 2),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2),
    discount NUMERIC(5, 2),
    tax_amount NUMERIC(10, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    entity_id INTEGER,
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Physical and digital books');
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('ELEC-001', 'Laptop', 1200.00, 50);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('BOOK-001', 'Database Design', 45.00, 200);
INSERT INTO customers (first_name, last_name, email, region) VALUES ('John', 'Doe', 'john.doe@example.com', 'North');
INSERT INTO customers (first_name, last_name, email, region) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'West');
GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT ON categories TO application_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('SYSTEM', 0, 'INITIALIZE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'CREATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'CREATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'CREATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'CREATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'CREATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 1, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 1, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'CREATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 2, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 2, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 3, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 3, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 4, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 4, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 5, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 5, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 6, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 6, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 7, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 7, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 8, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 8, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 9, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 9, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 10, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 10, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 11, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 11, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 12, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 12, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 13, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 13, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 14, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 14, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 15, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 15, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 16, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 16, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 17, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 17, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 18, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 18, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 19, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 19, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 20, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 20, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 21, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 21, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 22, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 22, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 23, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 23, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 24, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 24, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 25, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 25, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 26, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 26, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 27, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 27, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 28, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 28, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 29, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 29, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 1, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CUSTOMER', 2, 'UPDATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('PRODUCT', 2, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER', 30, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('ORDER_ITEM', 30, 'CREATE', 'application_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_name, entity_id, action_type, changed_by) VALUES ('CATEGORY', 2, 'UPDATE', 'admin');