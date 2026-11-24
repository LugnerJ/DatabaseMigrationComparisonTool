DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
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
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    preferences JSON DEFAULT '{}'::json
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_restocked_date TIMESTAMP WITH TIME ZONE,
    location_bin VARCHAR(20),
    UNIQUE (product_id, warehouse_code)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL,
    payment_method VARCHAR(50),
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity_ordered INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_data JSON,
    new_data JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (category_name, description, metadata) 
VALUES ('Electronics', 'Devices, gadgets and electronic components', '{"department": "Tech", "floor": 2}'::json);

INSERT INTO categories (category_name, description, metadata) 
VALUES ('Books', 'Paperbacks, hardcovers and e-books', '{"department": "Literature", "floor": 1}'::json);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences) 
VALUES ('John', 'Doe', 'john.doe.migration@example.com', '555-0199', 120, '{"newsletter": true, "theme": "dark"}'::json);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences) 
VALUES ('Jane', 'Smith', 'jane.smith.migration@example.com', '555-0188', 350, '{"newsletter": false, "theme": "light"}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, weight_grams, dimensions, attributes) 
VALUES (1, 'ELEC-LAPTOP-001', 'High-Performance 15-inch Laptop', 1299.99, 950.00, 1800.00, '35x24x2 cm', '{"brand": "Apex", "warranty_years": 2}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, weight_grams, dimensions, attributes) 
VALUES (1, 'ELEC-MOUSE-002', 'Ergonomic Wireless Mouse', 49.99, 18.50, 120.00, '12x7x4 cm', '{"brand": "ErgoTech", "dpi": 4000}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, weight_grams, dimensions, attributes) 
VALUES (2, 'BOOK-SQL-001', 'Advanced PostgreSQL Internals', 79.99, 35.00, 650.00, '24x18x4 cm', '{"author": "Database Expert", "pages": 500}'::json);

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_threshold, location_bin) 
VALUES (1, 'WH-EAST', 45, 10, 'A-12-3');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_threshold, location_bin) 
VALUES (2, 'WH-EAST', 150, 25, 'B-04-1');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_threshold, location_bin) 
VALUES (3, 'WH-WEST', 80, 15, 'C-01-9');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, total_amount, payment_method, internal_notes) 
VALUES (1, 'COMPLETED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 1349.98, 108.00, 15.00, 1472.98, 'CREDIT_CARD', 'Express shipping requested');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_purchase, discount_applied, line_total, fulfillment_status) 
VALUES (1, 1, 1, 1299.99, 0.00, 1299.99, 'FULFILLED');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_purchase, discount_applied, line_total, fulfillment_status) 
VALUES (1, 2, 1, 49.99, 0.00, 49.99, 'FULFILLED');

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data) 
VALUES ('orders', 1, 'INSERT', NULL, '{"order_id": 1, "customer_id": 1, "total_amount": 1472.98}'::json)