DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(20),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Hardcover and paperbacks');
INSERT INTO categories (name, description) VALUES ('Clothing', 'Apparel and accessories');

INSERT INTO products (category_id, name, sku, price, stock_count) VALUES (1, 'Laptop', 'LAP-001', 999.99, 50);
INSERT INTO products (category_id, name, sku, price, stock_count) VALUES (1, 'Mouse', 'MOU-002', 25.50, 200);
INSERT INTO products (category_id, name, sku, price, stock_count) VALUES (2, 'SQL Guide', 'BK-SQL-01', 45.00, 100);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1024.99, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.50);

ALTER TABLE products ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE categories ADD COLUMN parent_category_id INTEGER;

INSERT INTO audit_logs (table_name, operation, user_performed, details) VALUES ('products', 'INSERT', 'admin', 'Added new laptop stock');
INSERT INTO audit_logs (table_name, operation, user_performed, details) VALUES ('customers', 'INSERT', 'admin', 'Registered new customer');

-- Extending schema to simulate a growth in complexity
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    contact_email VARCHAR(255)
);
ALTER TABLE products ADD COLUMN supplier_id INTEGER REFERENCES suppliers(supplier_id);

INSERT INTO suppliers (name, contact_email) VALUES ('Global Tech', 'sales@globaltech.com');
UPDATE products SET supplier_id = 1 WHERE sku = 'LAP-001';

CREATE TABLE warehouse (
    warehouse_id SERIAL PRIMARY KEY,
    location_name VARCHAR(100),
    capacity INTEGER
);
ALTER TABLE products ADD COLUMN warehouse_id INTEGER REFERENCES warehouse(warehouse_id);

INSERT INTO warehouse (location_name, capacity) VALUES ('North Data Center', 5000);
UPDATE products SET warehouse_id = 1;

-- Finalizing by adding some more tracking tables
CREATE TABLE shipment_tracking (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    tracking_number VARCHAR(100),
    carrier VARCHAR(50),
    ship_date TIMESTAMP WITHOUT TIME ZONE
);
INSERT INTO shipment_tracking (order_id, tracking_number, carrier) VALUES (1, 'TRK998877', 'FedEx');

-- Dummy update to represent complex logic evolution
UPDATE orders SET internal_notes = 'Priority shipping requested' WHERE total_amount > 500;
UPDATE products SET is_active = FALSE WHERE stock_count = 0;