DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipment_items CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(30),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    tier VARCHAR(20) DEFAULT 'Standard',
    preferences JSON DEFAULT '{}'::json
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(255),
    phone VARCHAR(30),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    rating NUMERIC(3, 2) DEFAULT 3.00,
    is_preferred BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    notes TEXT
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) UNIQUE NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    reorder_quantity INTEGER NOT NULL DEFAULT 50,
    warehouse_location VARCHAR(50),
    last_restocked_date TIMESTAMP WITH TIME ZONE,
    is_reserved BOOLEAN DEFAULT FALSE
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    shipping_status VARCHAR(50) DEFAULT 'Pending',
    carrier VARCHAR(100),
    tracking_number VARCHAR(128),
    shipped_date TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    destination_address TEXT NOT NULL
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (name, description, metadata) 
VALUES ('Electronics', 'Devices, gadgets and electronic components', '{"department": "Tech", "floor": 3}'::json);

INSERT INTO categories (name, description, metadata) 
VALUES ('Books', 'Paperbacks, hardcovers, and digital literature', '{"department": "Media", "floor": 1}'::json);

INSERT INTO suppliers (company_name, contact_name, email, country, rating, is_preferred) 
VALUES ('Global Tech Supplies', 'John Doe', 'john@globaltech.com', 'USA', 4.50, TRUE);

INSERT INTO suppliers (company_name, contact_name, email, country, rating, is_preferred) 
VALUES ('Apex Literature Ltd', 'Jane Smith', 'jane@apexlit.co.uk', 'UK', 4.20, FALSE);

INSERT INTO products (category_id, supplier_id, sku, product_name, unit_price, cost_price, weight_kg, attributes) 
VALUES (1, 1, 'SKU-ELEC-001', 'Wireless Noise-Canceling Headphones', 199.99, 120.00, 0.350, '{"color": "black", "wireless": true}'::json);

INSERT INTO products (category_id, supplier_id, sku, product_name, unit_price, cost_price, weight_kg, attributes) 
VALUES (2, 2, 'SKU-BOOK-001', 'Advanced PostgreSQL Database Administration', 59.99, 35.00, 0.850, '{"author": "Expert DBA", "pages": 650}'::json);

INSERT INTO inventory (product_id, quantity_on_hand, reorder_level, reorder_quantity, warehouse_location) 
VALUES (1, 150, 20, 100, 'Aisle 4, Shelf B');

INSERT INTO inventory (product_id, quantity_on_hand, reorder_level, reorder_quantity, warehouse_location) 
VALUES (2, 75, 10, 50, 'Aisle 12, Shelf A');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, tier, preferences) 
VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0199', 250, 'Silver', '{"newsletter": true, "theme": "dark"}'::json);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, tier, preferences) 
VALUES ('Bob', 'Builder', 'bob.builder@example.com', '555-0144', 1200, 'Gold', '{"newsletter": false, "theme": "light"}'::json);

INSERT INTO shipments (customer_id, shipping_status, carrier, tracking_number, shipped_date, shipping_cost, destination_address) 
VALUES (1, 'Delivered', 'FedEx', 'FX123456789', CURRENT_TIMESTAMP - INTERVAL '3 days', 12.50, '123 Maple Street, Springfield, USA');

INSERT INTO shipment_items (shipment_id, product_id, quantity, unit_price, discount_applied) 
VALUES (1, 1, 1, 199.99, 10.00);

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values) 
VALUES ('products', 1, 'INSERT', NULL, '{"sku": "SKU-ELEC-001", "product_name": "Wireless Noise-Canceling Headphones"}'::json);

SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM shipments;