DROP ROLE IF EXISTS migration_app_user;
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
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    metadata JSON
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(150),
    country VARCHAR(60),
    rating NUMERIC(3, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    discontinued BOOLEAN DEFAULT FALSE,
    specs JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER NOT NULL,
    reorder_threshold INTEGER NOT NULL,
    restock_batch_size INTEGER,
    last_audited_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    shipping_address TEXT NOT NULL,
    destination_country VARCHAR(60) NOT NULL,
    carrier_name VARCHAR(50),
    tracking_code VARCHAR(100),
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    dispatched_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'PENDING'
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_shipped INTEGER NOT NULL,
    unit_price_at_sale NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 4) DEFAULT 0.0000
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    old_data JSON,
    new_data JSON,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_supplier ON products(supplier_id);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_shipments_customer ON shipments(customer_id);
CREATE INDEX idx_shipment_items_shipment ON shipment_items(shipment_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (name, description, is_active) VALUES 
('Electronics', 'Devices, gadgets, and electronic components', TRUE),
('Books', 'Physical books, novels, textbooks, and manuals', TRUE),
('Apparel', 'Clothing, footwear, and fashion accessories', TRUE);

INSERT INTO suppliers (company_name, contact_name, contact_email, country, rating) VALUES 
('Global Tech Supplies', 'Alice Smith', 'alice@globaltech.com', 'USA', 4.85),
('ReadWell Publishing', 'Bob Jones', 'bjones@readwell.org', 'UK', 4.20),
('Fashionista Inc', 'Clara Oswald', 'clara@fashionista.net', 'France', 4.60);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, status) VALUES 
('John', 'Doe', 'john.doe@example.com', '+1-555-0199', 150, 'ACTIVE'),
('Jane', 'Smith', 'jane.smith@example.com', '+1-555-0144', 320, 'ACTIVE'),
('Carlos', 'Gomez', 'carlos.gomez@example.com', '+34-91-555-0188', 45, 'ACTIVE');

INSERT INTO products (category_id, supplier_id, sku, product_name, unit_price, weight_kg, dimensions, specs) VALUES 
(1, 1, 'ELEC-LAP-001', 'Ultra Pro Laptop 15 inch', 1299.99, 1.850, '35x24x2', '{"processor": "i7", "ram": "16GB", "storage": "512GB SSD"}'),
(1, 1, 'ELEC-MOU-002', 'Wireless Ergonomic Mouse', 49.99, 0.120, '12x7x4', '{"dpi": "4000", "battery": "AA"}'),
(2, 2, 'BOOK-SQL-101', 'Mastering PostgreSQL 16', 59.99, 0.950, '24x19x4', '{"pages": 650, "edition": "1st"}'),
(3, 3, 'APPA-JAC-201', 'Winter Down Jacket', 189.50, 1.100, '60x40x10', '{"material": "Duck Down", "waterproof": true}');

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, reorder_threshold, restock_batch_size, last_audited_at) VALUES 
(1, 'WH-EAST-01', 45, 10, 25, CURRENT_TIMESTAMP),
(2, 'WH-EAST-01', 150, 30, 100, CURRENT_TIMESTAMP),
(3, 'WH-WEST-02', 80, 15, 50, CURRENT_TIMESTAMP),
(4, 'WH-NORTH-03', 30, 8, 20, CURRENT_TIMESTAMP);

INSERT INTO shipments (customer_id, shipping_address, destination_country, carrier_name, tracking_code, shipping_cost, dispatched_at, status) VALUES 
(1, '123 Elm Street, Springfield, IL 62701', 'USA', 'FedEx', 'FX123456789US', 15.00, CURRENT_TIMESTAMP, 'DISPATCHED'),
(2, '456 Oak Avenue, Metropolis, NY 10001', 'USA', 'UPS', 'UP987654321NY', 8.50, CURRENT_TIMESTAMP, 'IN_TRANSIT');

INSERT INTO shipment_items (shipment_id, product_id, quantity_shipped, unit_price_at_sale, discount_applied) VALUES 
(1, 1, 1, 1299.99, 0.0500),
(1, 2, 2, 49.99, 0.0000),
(2, 3, 1, 59.99, 0.1000);

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data) VALUES 
('products', 1, 'INSERT', NULL, '{"sku": "ELEC-LAP-001", "product_name": "Ultra Pro Laptop 15 inch"}'),
('shipments', 1, 'INSERT', NULL, '{"tracking_code": "FX123456789US", "status": "DISPATCHED"}')