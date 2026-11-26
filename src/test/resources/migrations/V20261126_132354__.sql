DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 0,
    parent_id INT
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    warranty_months INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone VARCHAR(50),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(10, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00
);
CREATE TABLE inventory (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(id),
    warehouse_location VARCHAR(100),
    reorder_level INT DEFAULT 10,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    aisle_number VARCHAR(10)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    row_id INT,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE ON categories TO service_app;
GRANT SELECT, INSERT, UPDATE ON products TO service_app;
GRANT SELECT, INSERT, UPDATE ON customers TO service_app;
GRANT SELECT, INSERT, UPDATE ON orders TO service_app;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_app;
GRANT SELECT, INSERT, UPDATE ON inventory TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;
GRANT SELECT ON categories TO report_viewer;
GRANT SELECT ON products TO report_viewer;
GRANT SELECT ON customers TO report_viewer;
GRANT SELECT ON orders TO report_viewer;
GRANT SELECT ON order_items TO report_viewer;
GRANT SELECT ON inventory TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;
ALTER TABLE categories ADD COLUMN metadata TEXT;
ALTER TABLE categories ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN brand_id INT;
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE inventory ADD COLUMN rack_number VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
INSERT INTO categories (name, description, priority) VALUES ('Electronics', 'Devices and gadgets', 1);
INSERT INTO categories (name, description, priority) VALUES ('Books', 'Print and digital', 2);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('ELEC-001', 'Smartphone', 699.99, 50);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('BOOK-001', 'Postgres Guide', 45.00, 100);
INSERT INTO customers (email, first_name, last_name) VALUES ('admin@example.com', 'System', 'Admin');
INSERT INTO orders (customer_id, total_amount) VALUES (1, 744.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 45.00);
INSERT INTO inventory (product_id, warehouse_location) VALUES (1, 'Main-A');
INSERT INTO inventory (product_id, warehouse_location) VALUES (2, 'Main-B');
INSERT INTO audit_logs (table_name, operation, row_id) VALUES ('products', 'INSERT', 1);
INSERT INTO audit_logs (table_name, operation, row_id) VALUES ('products', 'INSERT', 2);