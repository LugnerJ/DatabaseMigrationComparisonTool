DROP ROLE IF EXISTS migration_app_user;
CREATE ROLE migration_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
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
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE'
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    product_metadata JSON,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) NOT NULL,
    product_id INT REFERENCES products(product_id) NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) GENERATED ALWAYS AS ((quantity * unit_price) * (1.00 - discount)) STORED
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) NOT NULL,
    tracking_number VARCHAR(150) UNIQUE NOT NULL,
    carrier VARCHAR(100) NOT NULL,
    dispatch_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) DEFAULT 'DISPATCHED'
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INT REFERENCES shipments(shipment_id) NOT NULL,
    order_item_id INT REFERENCES order_items(order_item_id) NOT NULL,
    quantity_shipped INT NOT NULL
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', 'GOLD');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 'SILVER');

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components');

INSERT INTO categories (category_name, parent_category_id, description) 
VALUES ('Smartphones', 1, 'Mobile phones and accessories');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, weight_kg) 
VALUES (2, 'SuperPhone X', 'SPX-001-BLK', 999.99, 150, 0.450);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, weight_kg) 
VALUES (2, 'BudgetPhone Lite', 'BPL-002-WHT', 299.99, 500, 0.380);

INSERT INTO orders (customer_id, status, shipping_address, billing_address, total_amount) 
VALUES (1, 'PROCESSING', '123 Main St, Cityville', '123 Main St, Cityville', 1299.98);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) 
VALUES (1, 1, 1, 999.99, 0.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) 
VALUES (1, 2, 1, 299.99, 0.00);

INSERT INTO shipments (order_id, tracking_number, carrier, estimated_delivery) 
VALUES (1, 'TRK-987654321', 'FastLogistics', CURRENT_TIMESTAMP + INTERVAL '3 days');

INSERT INTO shipment_items (shipment_id, order_item_id, quantity_shipped) 
VALUES (1, 1, 1);

INSERT INTO audit_log (table_name, operation_type, record_id, old_values, new_values) 
VALUES ('orders', 'INSERT', 1, NULL, '{"status": "PROCESSING", "total_amount": 1299.98}')