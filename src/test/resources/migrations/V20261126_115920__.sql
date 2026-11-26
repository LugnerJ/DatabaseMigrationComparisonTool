DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS readonly_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    sort_order INTEGER DEFAULT 0,
    parent_id INTEGER
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight DECIMAL(8, 2),
    dimensions TEXT,
    manufacturer VARCHAR(255),
    is_taxable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    membership_level VARCHAR(50) DEFAULT 'BRONZE',
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount DECIMAL(15, 2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    shipping_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT
);
CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    carrier_name VARCHAR(100),
    shipped_date TIMESTAMP,
    estimated_delivery TIMESTAMP,
    delivery_status VARCHAR(50),
    manifest_id VARCHAR(100)
);
CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    condition_notes TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    user_performed VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO categories (category_name, description) VALUES ('Electronics', 'All electronic gadgets'), ('Furniture', 'Home and office furniture'), ('Books', 'Fiction and non-fiction'), ('Toys', 'Games and playthings'), ('Clothing', 'Apparel and accessories');
INSERT INTO products (product_name, sku, price, stock_quantity) VALUES ('Laptop', 'ELEC-001', 999.99, 50), ('Desk Chair', 'FURN-001', 150.00, 20), ('Novel', 'BOOK-001', 15.99, 100), ('Action Figure', 'TOY-001', 25.00, 200), ('T-Shirt', 'CLOT-001', 20.00, 300);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com'), ('Jane', 'Smith', 'jane.smith@example.com'), ('Robert', 'Brown', 'rbrown@example.com');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;
ALTER TABLE products ADD COLUMN discount_percent INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE shipments ADD COLUMN weight_kg DECIMAL(10, 2);
ALTER TABLE categories ADD COLUMN icon_url TEXT;
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('MIGRATION', 'SYSTEM', 'Initial schema deployment completed.');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('MIGRATION', 'PRODUCTS', 'Added discount_percent column.');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('MIGRATION', 'ORDERS', 'Added priority_flag column.');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('MIGRATION', 'CUSTOMERS', 'Added birth_date column.');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('MIGRATION', 'SHIPMENTS', 'Added weight_kg column.');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('MIGRATION', 'CATEGORIES', 'Added icon_url column.');
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;
SELECT 31;
SELECT 32;
SELECT 33;
SELECT 34;
SELECT 35;
SELECT 36;
SELECT 37;
SELECT 38;
SELECT 39;
SELECT 40;