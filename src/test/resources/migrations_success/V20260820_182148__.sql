DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS shipment_items CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS stores CASCADE;

CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,
    store_name VARCHAR(150) NOT NULL,
    region VARCHAR(100) NOT NULL,
    opened_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    operational_budget NUMERIC(15, 2) CHECK (operational_budget >= 0),
    metadata TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    store_id INTEGER REFERENCES stores(store_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) CHECK (salary > 0),
    job_title VARCHAR(100) NOT NULL,
    performance_score INTEGER CHECK (performance_score BETWEEN 1 AND 10)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    phone VARCHAR(50),
    email VARCHAR(255),
    country VARCHAR(100) NOT NULL,
    rating NUMERIC(3, 2) CHECK (rating BETWEEN 0.00 AND 5.00),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(250) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    weight_kg NUMERIC(8, 3) CHECK (weight_kg >= 0),
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    details TEXT
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    store_id INTEGER REFERENCES stores(store_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_in_stock INTEGER NOT NULL CHECK (quantity_in_stock >= 0),
    reorder_threshold INTEGER NOT NULL CHECK (reorder_threshold >= 0),
    last_restock_date TIMESTAMP,
    aisle_location VARCHAR(20)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    store_id INTEGER REFERENCES stores(store_id),
    dispatch_date TIMESTAMP NOT NULL,
    estimated_arrival TIMESTAMP NOT NULL,
    actual_arrival TIMESTAMP,
    shipment_status VARCHAR(50) NOT NULL,
    tracking_number VARCHAR(150) UNIQUE
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_shipped INTEGER NOT NULL CHECK (quantity_shipped > 0),
    unit_cost NUMERIC(12, 2) NOT NULL CHECK (unit_cost >= 0),
    received_quantity INTEGER CHECK (received_quantity >= 0)
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    executed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    execution_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO stores (store_name, region, operational_budget, metadata) 
VALUES 
('Downtown Flagship', 'North', 1500000.00, '{"floors": 3, "parking": true}'),
('Suburban Hub', 'West', 850000.50, '{"floors": 1, "parking": true}'),
('Airport Express', 'East', 400000.00, '{"floors": 1, "parking": false}');

INSERT INTO employees (store_id, first_name, last_name, email, salary, job_title, performance_score) 
VALUES 
(1, 'Alice', 'Smith', 'alice.smith@store.com', 75000.00, 'Store Manager', 9),
(1, 'Bob', 'Jones', 'bob.jones@store.com', 45000.00, 'Sales Associate', 7),
(2, 'Charlie', 'Brown', 'charlie.brown@store.com', 62000.00, 'Assistant Manager', 8),
(3, 'Diana', 'Prince', 'diana.prince@store.com', 55000.00, 'Supervisor', 10);

INSERT INTO suppliers (supplier_name, contact_name, phone, email, country, rating) 
VALUES 
('Global Logistics Corp', 'John Doe', '+1-800-555-0199', 'contact@globalogistics.com', 'USA', 4.50),
('Euro Goods GmbH', 'Greta Fischer', '+49-30-5550144', 'info@eurogoods.de', 'Germany', 4.80),
('Pacific Traders', 'Kenji Sato', '+81-3-5550177', 'sales@pacifictraders.jp', 'Japan', 4.20);

INSERT INTO categories (category_name, parent_category_id, description, is_taxable) 
VALUES 
('Electronics', NULL, 'Devices and accessories', TRUE),
('Audio', 1, 'Sound equipment and headphones', TRUE),
('Apparel', NULL, 'Clothing and garments', TRUE),
('Groceries', NULL, 'Food and beverage items', FALSE);

INSERT INTO products (supplier_id, category_id, product_name, sku, unit_price, weight_kg, discontinued, details) 
VALUES 
(1, 2, 'Wireless Noise-Canceling Headphones', 'ELEC-AUD-001', 199.99, 0.350, FALSE, 'High fidelity over-ear headphones with active noise cancellation'),
(1, 2, 'Bluetooth Sport Earbuds', 'ELEC-AUD-002', 79.99, 0.080, FALSE, 'Water-resistant earbuds for active lifestyle'),
(2, 3, 'Merino Wool Thermal Sweater', 'APPA-WOOL-001', 120.00, 0.450, FALSE, '100% pure merino wool for extreme cold'),
(3, 4, 'Organic Green Tea Extract', 'GRO-TEA-001', 24.50, 0.200, FALSE, 'Premium Japanese green tea leaves');

INSERT INTO inventory (store_id, product_id, quantity_in_stock, reorder_threshold, last_restock_date, aisle_location) 
VALUES 
(1, 1, 150, 20, CURRENT_TIMESTAMP, 'Aisle 4B'),
(1, 2, 300, 50, CURRENT_TIMESTAMP, 'Aisle 4A'),
(2, 3, 75, 15, CURRENT_TIMESTAMP, 'Aisle 2C'),
(3, 4, 200, 40, CURRENT_TIMESTAMP, 'Aisle 1B');

INSERT INTO shipments (supplier_id, store_id, dispatch_date, estimated_arrival, actual_arrival, shipment_status, tracking_number) 
VALUES 
(1, 1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP - INTERVAL '1 day', 'DELIVERED', 'TRK-99882211'),
(2, 2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '3 days', NULL, 'IN_TRANSIT', 'TRK-44332211'),
(3, 3, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 'PROCESSING', 'TRK-11223344');

INSERT INTO shipment_items (shipment_id, product_id, quantity_shipped, unit_cost, received_quantity) 
VALUES 
(1, 1, 50, 150.00, 50),
(1, 2, 100, 60.00, 100),
(2, 3, 40, 90.00, NULL),
(3, 4, 100, 18.00, NULL);

INSERT INTO audit_log (table_name, operation, record_id, details) 
VALUES 
('stores', 'INSERT', 1, 'Initial seed data insertion for Downtown Flagship'),
('stores', 'INSERT', 2, 'Initial seed data insertion for Suburban Hub'),
('stores', 'INSERT', 3, 'Initial seed data insertion for Airport Express');

ALTER TABLE stores ALTER COLUMN operational_budget SET NOT NULL;
ALTER TABLE employees ALTER COLUMN performance_score SET DEFAULT 5;
ALTER TABLE suppliers ALTER COLUMN rating SET DEFAULT 3.00;
ALTER TABLE products ALTER COLUMN unit_price SET DEFAULT 0.00;
ALTER TABLE inventory ALTER COLUMN quantity_in_stock SET DEFAULT 0;