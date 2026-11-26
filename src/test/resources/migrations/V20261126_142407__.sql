DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER,
    display_order INTEGER DEFAULT 0
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    manufacturer VARCHAR(255),
    weight NUMERIC(10, 2),
    dimensions VARCHAR(100)
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    discount_applied NUMERIC(10, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_date DATE,
    notes TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    session_id VARCHAR(255)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN preferences TEXT;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE products ADD COLUMN brand VARCHAR(255);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE products ADD COLUMN reorder_level INTEGER;
ALTER TABLE orders ADD COLUMN currency VARCHAR(3);
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE orders ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN instructions TEXT;
INSERT INTO categories (name, description, display_order) VALUES ('Electronics', 'Devices and Gadgets', 1);
INSERT INTO categories (name, description, display_order) VALUES ('Books', 'Physical and Digital Books', 2);
INSERT INTO categories (name, description, display_order) VALUES ('Home', 'Furniture and Appliances', 3);
INSERT INTO products (name, sku, price, stock_quantity, manufacturer) VALUES ('Laptop', 'LAP-001', 999.99, 50, 'TechCorp');
INSERT INTO products (name, sku, price, stock_quantity, manufacturer) VALUES ('Mouse', 'MOU-001', 25.50, 200, 'LogiGear');
INSERT INTO products (name, sku, price, stock_quantity, manufacturer) VALUES ('Keyboard', 'KEY-001', 45.00, 150, 'KeyMaster');
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (customer_id, status, total_amount, currency) VALUES (1, 'PENDING', 1025.49, 'USD');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.50);
INSERT INTO audit_logs (event_name, table_name, record_id, changed_by) VALUES ('INSERT', 'customers', 1, 'admin');
INSERT INTO audit_logs (event_name, table_name, record_id, changed_by) VALUES ('INSERT', 'orders', 1, 'admin');
UPDATE customers SET is_active = TRUE WHERE customer_id = 1;
UPDATE products SET stock_quantity = 49 WHERE product_id = 1;
UPDATE products SET stock_quantity = 199 WHERE product_id = 2;
COMMIT;