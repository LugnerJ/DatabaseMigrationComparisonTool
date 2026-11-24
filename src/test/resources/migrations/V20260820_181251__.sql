CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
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
    metadata JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    preferences JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITHOUT TIME ZONE,
    is_damaged BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSONB,
    new_data JSONB
);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO app_user;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO app_user;

GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON inventory TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_log TO reporting_user;

ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_log OWNER TO migration_admin;

INSERT INTO categories (name, description, is_active, metadata) 
VALUES ('Electronics', 'Electronic devices and accessories', TRUE, '{"department": "Tech", "floor": 3}'::jsonb);

INSERT INTO categories (name, description, is_active, metadata) 
VALUES ('Books', 'Paperback and hardcover books', TRUE, '{"department": "Literature", "floor": 1}'::jsonb);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, status, preferences) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0199', 150, 'ACTIVE', '{"newsletter": true, "theme": "dark"}'::jsonb);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, status, preferences) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0142', 320, 'ACTIVE', '{"newsletter": false, "theme": "light"}'::jsonb);

INSERT INTO products (category_id, sku, name, description, unit_price, cost_price, weight_kg, dimensions, is_discontinued, attributes) 
VALUES (1, 'ELEC-LAP-001', 'High-Performance Laptop', '15-inch screen, 16GB RAM, 512GB SSD', 1299.99, 850.00, 1.850, '35x24x2 cm', FALSE, '{"brand": "Aura", "warranty_years": 2}'::jsonb);

INSERT INTO products (category_id, sku, name, description, unit_price, cost_price, weight_kg, dimensions, is_discontinued, attributes) 
VALUES (2, 'BOOK-SQL-001', 'Advanced PostgreSQL Administration', 'Comprehensive guide for DBAs and developers', 59.99, 25.00, 0.950, '23x15x4 cm', FALSE, '{"author": "Expert DBA", "pages": 650}'::jsonb);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, reorder_threshold, is_damaged) 
VALUES (1, 'WH-NORTH-A1', 45, 10, FALSE);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, reorder_threshold, is_damaged) 
VALUES (2, 'WH-SOUTH-B3', 120, 25, FALSE);

INSERT INTO orders (customer_id, status, shipping_address, billing_address, total_amount, tax_amount, discount_amount, shipping_cost, tracking_number) 
VALUES (1, 'COMPLETED', '123 Elm Street, Springfield, IL', '123 Elm Street, Springfield, IL', 1359.98, 108.80, 0.00, 15.00, 'TRK987654321');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES (1, 1, 1, 1299.99, 0.00, 1299.99);

INSERT INTO audit_log (table_name, operation_type, record_id, old_data, new_data) 
VALUES ('orders', 'INSERT', 1, NULL, '{"order_id": 1, "status": "COMPLETED", "total_amount": 1359.98}'::jsonb)