DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    preferences TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    product_id INTEGER REFERENCES products(product_id) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) GENERATED ALWAYS AS ((unit_price * quantity) * (1.00 - discount)) STORED
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    carrier_name VARCHAR(50) NOT NULL,
    tracking_number VARCHAR(100),
    shipped_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(30) DEFAULT 'Processing'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Books', 'Physical and electronic books of all genres'),
('Apparel', 'Clothing and fashion accessories'),
('Home & Garden', 'Furniture, tools, and decorative items');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences) VALUES 
('John', 'Doe', 'john.doe.migration@example.com', '555-0101', 150, 'Prefers email notifications'),
('Jane', 'Smith', 'jane.smith.migration@example.com', '555-0202', 320, 'Frequent buyer, express shipping'),
('Bob', 'Johnson', 'bob.johnson.migration@example.com', '555-0303', 45, 'First time customer');

INSERT INTO products (sku, product_name, category_id, unit_price, units_in_stock, reorder_level, weight_kg, dimensions) VALUES 
('ELEC-001', 'Wireless Mouse', 1, 29.99, 150, 20, 0.150, '10x5x3 cm'),
('ELEC-002', 'Mechanical Keyboard', 1, 89.99, 75, 15, 0.950, '45x15x4 cm'),
('BOOK-001', 'Advanced PostgreSQL 16 Guide', 2, 59.99, 40, 5, 0.800, '24x19x3 cm'),
('APPA-001', 'Cotton T-Shirt', 3, 19.99, 200, 30, 0.200, '30x20x1 cm'),
('HOME-001', 'LED Desk Lamp', 4, 34.99, 60, 10, 1.200, '50x15x15 cm');

INSERT INTO orders (customer_id, shipping_address, billing_address, shipping_cost, tax_amount, discount_amount, notes) VALUES 
(1, '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 5.00, 3.50, 0.00, 'Leave package at front door'),
(2, '456 Oak Rd, Townsville, ST 67890', '456 Oak Rd, Townsville, ST 67890', 12.50, 12.00, 5.00, 'Signature required on delivery'),
(3, '789 Pine Ave, Villageburg, ST 11122', '789 Pine Ave, Villageburg, ST 11122', 0.00, 2.00, 0.00, 'Gift wrap requested');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 29.99, 1, 0.00),
(1, 4, 19.99, 2, 0.05),
(2, 2, 89.99, 1, 0.10),
(2, 3, 59.99, 1, 0.00),
(3, 5, 34.99, 1, 0.00);

INSERT INTO shipments (order_id, carrier_name, tracking_number, shipment_status) VALUES 
(1, 'FastParcel', 'FP-9988776655', 'In Transit'),
(2, 'GlobalExpress', 'GE-1122334455', 'Delivered'),
(3, 'SpeedyLogistics', 'SL-5544332211', 'Processing');

INSERT INTO audit_logs (table_name, operation_type, record_id, performed_by, old_values, new_values) VALUES 
('customers', 'INSERT', 1, 'system', NULL, 'first_name: John, last_name: Doe'),
('customers', 'INSERT', 2, 'system', NULL, 'first_name: Jane, last_name: Smith'),
('customers', 'INSERT', 3, 'system', NULL, 'first_name: Bob, last_name: Johnson');

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM shipments;
SELECT COUNT(*) FROM audit_logs;
SELECT COUNT(*) FROM categories