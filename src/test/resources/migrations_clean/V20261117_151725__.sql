DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS preferences;
DROP TABLE IF EXISTS warehouse_locations;
DROP TABLE IF EXISTS suppliers;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse_locations (
    location_id SERIAL PRIMARY KEY,
    aisle VARCHAR(10),
    shelf VARCHAR(10),
    bin VARCHAR(10),
    capacity INTEGER
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    location_id INTEGER REFERENCES warehouse_locations(location_id),
    stock_level INTEGER,
    last_restock_date TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_email VARCHAR(255),
    rating INTEGER
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50),
    shipping_address TEXT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(12, 2)
);

CREATE TABLE preferences (
    pref_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    theme VARCHAR(50),
    notifications_enabled BOOLEAN,
    language_code VARCHAR(10)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    row_id INTEGER,
    changed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Gadgets and hardware');
INSERT INTO categories (category_name, description) VALUES ('Books', 'Print and digital');
INSERT INTO suppliers (company_name, contact_email, rating) VALUES ('Global Tech', 'sales@globaltech.com', 5);
INSERT INTO warehouse_locations (aisle, shelf, bin, capacity) VALUES ('A1', 'S1', 'B1', 100);

ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE products ADD COLUMN dimension_x NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN dimension_y NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN dimension_z NUMERIC(10, 2);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE inventory ADD COLUMN min_threshold INTEGER;
ALTER TABLE inventory ADD COLUMN max_threshold INTEGER;
ALTER TABLE preferences ADD COLUMN newsletter_opt_in BOOLEAN;
ALTER TABLE preferences ADD COLUMN timezone VARCHAR(50);

INSERT INTO products (category_id, product_name, sku, price, stock_quantity, weight, manufacturer) 
VALUES (1, 'Laptop', 'LAP-001', 1200.00, 50, 2.5, 'TechCorp');
INSERT INTO products (category_id, product_name, sku, price, stock_quantity, weight, manufacturer) 
VALUES (2, 'SQL Guide', 'BK-999', 45.00, 200, 0.8, 'EduPress');

UPDATE products SET price = 1150.00 WHERE sku = 'LAP-001';
UPDATE inventory SET min_threshold = 10, max_threshold = 500 WHERE product_id = 1;
UPDATE customers SET loyalty_points = 100 WHERE email = 'test@example.com';

INSERT INTO audit_logs (event_type, table_name, row_id, changed_by, severity_level) 
VALUES ('INSERT', 'products', 1, 'admin', 'INFO');
INSERT INTO audit_logs (event_type, table_name, row_id, changed_by, severity_level) 
VALUES ('UPDATE', 'products', 1, 'admin', 'WARN');

ALTER TABLE categories RENAME COLUMN description TO details;
ALTER TABLE suppliers RENAME COLUMN rating TO quality_score;
ALTER TABLE products RENAME COLUMN manufacturer TO brand_name;
ALTER TABLE warehouse_locations RENAME COLUMN aisle TO warehouse_section;
ALTER TABLE preferences RENAME COLUMN theme TO user_interface_theme;

COMMENT ON TABLE orders IS 'Primary table for all customer transactions';
COMMENT ON COLUMN orders.total_amount IS 'The calculated total inclusive of tax';
COMMENT ON TABLE products IS 'Master product catalog';
COMMENT ON COLUMN products.sku IS 'Stock Keeping Unit unique identifier';