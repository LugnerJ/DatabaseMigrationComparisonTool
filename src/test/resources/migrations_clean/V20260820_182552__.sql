DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(30),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    preferences JSON DEFAULT '{}'::json
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tracking_number VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) UNIQUE,
    quantity_available INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    warehouse_location VARCHAR(50) NOT NULL,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_admin;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_analyst;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON categories, customers, products, orders, order_items, inventory TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

GRANT SELECT ON categories, customers, products, orders, order_items, inventory, audit_log TO migration_analyst;

INSERT INTO categories (name, description, metadata) 
VALUES 
('Electronics', 'Devices, gadgets, and electronic accessories', '{"department": "Tech", "floor": 1}'::json),
('Apparel', 'Clothing, footwear, and fashion accessories', '{"department": "Fashion", "floor": 2}'::json),
('Home & Garden', 'Furniture, decor, and gardening tools', '{"department": "Lifestyle", "floor": 3}'::json);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, preferences)
VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 150, '{"newsletter": true, "theme": "dark"}'::json),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 320, '{"newsletter": false, "theme": "light"}'::json),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', 85, '{"newsletter": true, "theme": "auto"}'::json);

INSERT INTO products (category_id, sku, name, description, unit_price, cost_price, weight_grams, dimensions, attributes)
VALUES 
(1, 'ELEC-LAP-001', 'Pro Laptop 15", 16GB RAM, 512GB SSD', 'High performance portable computer', 1299.99, 950.00, 1800.00, '35x24x2 cm', '{"brand": "Acme", "color": "silver"}'::json),
(1, 'ELEC-MOU-002', 'Wireless Optical Mouse', 'Ergonomic wireless mouse with USB receiver', 29.99, 12.50, 120.00, '10x6x4 cm', '{"brand": "ErgoTech", "dpi": 1600}'::json),
(2, 'APPA-JAC-001', 'Waterproof Winter Jacket', 'Warm insulated jacket for cold weather', 149.99, 65.00, 950.00, 'N/A', '{"size": "L", "material": "Gore-Tex"}'::json),
(3, 'HOME-LED-001', 'Smart LED Desk Lamp', 'Dimmable desk lamp with color temperature control', 49.99, 20.00, 600.00, '40x15x15 cm', '{"lumens": 800, "smart": true}'::json);

INSERT INTO inventory (product_id, quantity_available, quantity_reserved, warehouse_location, reorder_threshold, last_restock_date)
VALUES 
(1, 45, 2, 'WH-A1-S3', 10, CURRENT_TIMESTAMP - INTERVAL '5 days'),
(2, 150, 5, 'WH-A1-S8', 25, CURRENT_TIMESTAMP - INTERVAL '10 days'),
(3, 30, 1, 'WH-B2-F1', 8, CURRENT_TIMESTAMP - INTERVAL '2 days'),
(4, 75, 4, 'WH-C3-D4', 15, CURRENT_TIMESTAMP - INTERVAL '12 days');

INSERT INTO orders (customer_id, status, shipping_address, billing_address, subtotal, tax_amount, shipping_cost, total_amount, tracking_number, notes)
VALUES 
(1, 'COMPLETED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 1329.98, 106.40, 15.00, 1451.38, 'TRK100029384', 'Please leave package on front porch'),
(2, 'PROCESSING', '456 Market Rd, Townsville, ST 67890', '456 Market Rd, Townsville, ST 67890', 149.99, 12.00, 10.00, 171.99, 'TRK100029385', 'Gift wrapping requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_line_amount)
VALUES 
(1, 1, 1, 1299.99, 0.00, 1299.99),
(1, 2, 1, 29.99, 0.00, 29.99),
(2, 3, 1, 149.99, 0.00, 149.99);

INSERT INTO audit_log (table_name, record_id, action_type, old_values, new_values)
VALUES 
('products', 1, 'INSERT', NULL, '{"sku": "ELEC-LAP-001", "name": "Pro Laptop 15"}'::json),
('orders', 1, 'INSERT', NULL, '{"order_id": 1, "total_amount": 1451.38}'::json);

ALTER TABLE categories ADD COLUMN display_order INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE products ADD COLUMN warranty_months INTEGER DEFAULT 12;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_audit_log_table_record ON audit_log(table_name, record_id);

SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM inventory;
SELECT COUNT(*) FROM audit_log;