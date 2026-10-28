DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipment_items CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_status VARCHAR(50) DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS ((quantity * unit_price) - discount) STORED
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    dispatched_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) DEFAULT 'DISPATCHED'
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INT REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    order_item_id INT REFERENCES order_items(order_item_id),
    quantity_shipped INT NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_names ON customers(last_name, first_name);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_shipments_order ON shipments(order_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(120);
ALTER TABLE customers ALTER COLUMN last_name SET DATA TYPE VARCHAR(120);
ALTER TABLE products ALTER COLUMN product_name SET DATA TYPE VARCHAR(250);
ALTER TABLE orders ALTER COLUMN order_status SET DATA TYPE VARCHAR(60);
ALTER TABLE shipments ALTER COLUMN carrier_name SET DATA TYPE VARCHAR(120);

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, metadata) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', 1500.00, '{"tier": "gold", "notes": "Preferred customer"}');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, metadata) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 2500.00, '{"tier": "platinum", "notes": "Corporate account"}');

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Electronic devices and accessories');

INSERT INTO categories (parent_category_id, category_name, description) 
VALUES (1, 'Smartphones', 'Mobile phones and smart devices');

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, attributes) 
VALUES (2, 'PHONE-001', 'SuperPhone X', 999.99, 150, '{"color": "black", "storage": "128GB"}');

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, attributes) 
VALUES (2, 'PHONE-002', 'SuperPhone Pro', 1299.99, 85, '{"color": "silver", "storage": "256GB"}');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, total_amount, tax_amount, discount_amount) 
VALUES (1, 'PROCESSING', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 999.99, 80.00, 0.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) 
VALUES (1, 1, 1, 999.99, 0.00);

INSERT INTO shipments (order_id, carrier_name, tracking_number, shipment_status) 
VALUES (1, 'FastLogistics', 'TRK123456789', 'DISPATCHED');

INSERT INTO shipment_items (shipment_id, order_item_id, quantity_shipped) 
VALUES (1, 1, 1);

INSERT INTO audit_logs (table_name, operation, record_id, new_values) 
VALUES ('customers', 'INSERT', 1, '{"customer_id": 1, "email": "john.doe@example.com"}');

INSERT INTO audit_logs (table_name, operation, record_id, new_values) 
VALUES ('products', 'INSERT', 1, '{"product_id": 1, "sku": "PHONE-001"}')