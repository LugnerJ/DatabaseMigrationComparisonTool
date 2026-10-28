DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_available BOOLEAN DEFAULT TRUE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL
);

CREATE TABLE inventory_items (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    warehouse_location VARCHAR(50) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 5,
    last_restocked_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_product ON inventory_items(product_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_time ON audit_logs(performed_at);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Books', 'Physical and electronic books across various genres'),
('Home & Kitchen', 'Appliances, cookware, and interior decor items'),
('Apparel', 'Clothing, footwear, and fashion accessories'),
('Sports & Outdoors', 'Equipment and gear for outdoor activities');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, metadata) VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 150, '{"tier": "gold", "preferences": {"newsletter": true}}'::json),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', 75, '{"tier": "silver", "preferences": {"newsletter": false}}'::json),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0102', 300, '{"tier": "platinum", "preferences": {"newsletter": true}}'::json),
('Bob', 'Brown', 'bob.brown@example.com', '555-0103', 10, '{"tier": "bronze", "preferences": {"newsletter": false}}'::json),
('Charlie', 'Davis', 'charlie.davis@example.com', '555-0104', 500, '{"tier": "platinum", "preferences": {"newsletter": true}}'::json);

INSERT INTO products (category_id, product_name, sku, unit_price, weight_kg, attributes) VALUES 
(1, 'Wireless Ergonomic Mouse', 'ELEC-MOU-001', 49.99, 0.150, '{"color": "black", "wireless": true, "battery": "AA"}'::json),
(1, 'Mechanical Gaming Keyboard', 'ELEC-KEY-002', 129.99, 0.950, '{"color": "rgb", "switch": "blue", "wired": true}'::json),
(2, 'Advanced Relational Database Design', 'BOOK-DB-101', 59.99, 0.800, '{"pages": 450, "format": "hardcover", "edition": 3}'::json),
(3, 'Stainless Steel Coffee Press', 'HOME-COF-201', 34.99, 0.600, '{"capacity_l": 1.0, "material": "stainless_steel"}'::json),
(4, 'Waterproof Hiking Jacket', 'APPA-JAC-301', 199.99, 0.450, '{"size": "L", "color": "navy_blue", "waterproof": true}'::json),
(5, 'Carbon Fiber Trekking Poles', 'SPOR-POL-401', 89.99, 0.500, '{"material": "carbon_fiber", "collapsible": true}'::json);

INSERT INTO inventory_items (product_id, warehouse_location, stock_quantity, reorder_level) VALUES 
(1, 'WH-EAST-A1', 150, 20),
(2, 'WH-EAST-A2', 75, 15),
(3, 'WH-WEST-B1', 200, 30),
(4, 'WH-WEST-B2', 120, 25),
(5, 'WH-NORTH-C1', 60, 10),
(6, 'WH-NORTH-C2', 90, 15);

INSERT INTO orders (customer_id, status, total_amount, shipping_address, billing_address, tracking_number, notes) VALUES 
(1, 'COMPLETED', 179.98, '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 'TRK-99887766', 'Leave package at front door.'),
(2, 'PROCESSING', 199.99, '456 Oak Ave, Townsville, ST 67890', '456 Oak Ave, Townsville, ST 67890', 'TRK-55443322', 'Call upon arrival.'),
(3, 'SHIPPED', 119.98, '789 Pine Rd, Villager, ST 13579', '789 Pine Rd, Villager, ST 13579', 'TRK-11223344', 'Fragile items included.'),
(4, 'PENDING', 34.99, '321 Elm St, Hamlet, ST 24680', '321 Elm St, Hamlet, ST 24680', NULL, 'Standard shipping.'),
(5, 'COMPLETED', 219.98, '654 Maple Dr, Metropolis, ST 97531', '654 Maple Dr, Metropolis, ST 97531', 'TRK-99001122', 'Express delivery requested.');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, line_total) VALUES 
(1, 1, 1, 49.99, 0.00, 49.99),
(1, 2, 1, 129.99, 0.00, 129.99),
(2, 5, 1, 199.99, 0.00, 199.99),
(3, 3, 2, 59.99, 0.00, 119.98),
(4, 4, 1, 34.99, 0.00, 34.99),
(5, 1, 1, 49.99, 0.00, 49.99),
(5, 6, 2, 89.99, 0.00, 179.98);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values) VALUES 
('customers', 'INSERT', 1, '{}'::json, '{"customer_id": 1, "email": "john.doe@example.com"}'::json),
('customers', 'INSERT', 2, '{}'::json, '{"customer_id": 2, "email": "jane.smith@example.com"}'::json),
('products', 'INSERT', 1, '{}'::json, '{"product_id": 1, "sku": "ELEC-MOU-001"}'::json),
('orders', 'INSERT', 1, '{}'::json, '{"order_id": 1, "status": "COMPLETED"}'::json);