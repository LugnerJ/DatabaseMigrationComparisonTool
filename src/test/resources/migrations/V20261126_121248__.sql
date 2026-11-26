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
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    loyalty_points INTEGER DEFAULT 0,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE,
    description TEXT,
    parent_category_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_by VARCHAR(50)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER REFERENCES categories(category_id),
    manufacturer VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 2),
    dimensions VARCHAR(50),
    tax_rate NUMERIC(5, 4) DEFAULT 0.0500,
    last_restock_date TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(12, 2),
    shipping_address TEXT,
    payment_method VARCHAR(50),
    currency VARCHAR(3) DEFAULT 'USD',
    is_gift BOOLEAN DEFAULT FALSE,
    estimated_delivery DATE,
    tracking_number VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    subtotal NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    record_id INTEGER,
    operation VARCHAR(10),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    session_id VARCHAR(100),
    application_name VARCHAR(50)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT INSERT ON audit_logs TO application_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_contact VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS processed_by VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS sort_order INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);

INSERT INTO categories (category_name, description, is_active) VALUES ('Electronics', 'All electronic devices', TRUE);
INSERT INTO categories (category_name, description, is_active) VALUES ('Books', 'Print and digital books', TRUE);
INSERT INTO categories (category_name, description, is_active) VALUES ('Home', 'Home decor and appliances', TRUE);
INSERT INTO categories (category_name, description, is_active) VALUES ('Toys', 'Games and toys for all ages', TRUE);
INSERT INTO categories (category_name, description, is_active) VALUES ('Sports', 'Equipment for sports', TRUE);

INSERT INTO products (product_name, sku, price, stock_quantity, category_id) VALUES ('Laptop', 'ELEC-001', 999.99, 50, 1);
INSERT INTO products (product_name, sku, price, stock_quantity, category_id) VALUES ('Smartphone', 'ELEC-002', 499.99, 100, 1);
INSERT INTO products (product_name, sku, price, stock_quantity, category_id) VALUES ('Desk Lamp', 'HOME-001', 25.50, 200, 3);
INSERT INTO products (product_name, sku, price, stock_quantity, category_id) VALUES ('Novel', 'BOOK-001', 15.00, 500, 2);
INSERT INTO products (product_name, sku, price, stock_quantity, category_id) VALUES ('Soccer Ball', 'SPRT-001', 30.00, 75, 5);

INSERT INTO customers (first_name, last_name, email, region_code) VALUES ('John', 'Doe', 'john.doe@example.com', 'US-NY');
INSERT INTO customers (first_name, last_name, email, region_code) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'US-CA');

INSERT INTO orders (customer_id, status, total_amount, payment_method) VALUES (1, 'PENDING', 1025.49, 'CREDIT_CARD');
INSERT INTO orders (customer_id, status, total_amount, payment_method) VALUES (2, 'SHIPPED', 45.00, 'PAYPAL');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 3, 1, 25.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 4, 3, 15.00);

INSERT INTO audit_logs (table_name, record_id, operation, changed_by, severity_level) VALUES ('customers', 1, 'INSERT', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, record_id, operation, changed_by, severity_level) VALUES ('products', 2, 'UPDATE', 'admin', 'WARN');