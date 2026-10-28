DROP TABLE IF EXISTS order_details CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT true,
    parent_category_id INTEGER REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    sku VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_available BOOLEAN DEFAULT true,
    manufacturer VARCHAR(255),
    weight_kg NUMERIC(10, 3)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(255) NOT NULL UNIQUE,
    location VARCHAR(500) NOT NULL,
    capacity_units INTEGER NOT NULL CHECK (capacity_units > 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_operational BOOLEAN DEFAULT true
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    warehouse_id INTEGER NOT NULL REFERENCES warehouses(warehouse_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    reorder_level INTEGER DEFAULT 10 CHECK (reorder_level >= 0),
    last_restock_date TIMESTAMP,
    UNIQUE(product_id, warehouse_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    billing_address VARCHAR(500) NOT NULL,
    shipping_address VARCHAR(500),
    customer_since TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    is_premium BOOLEAN DEFAULT false,
    preferred_warehouse_id INTEGER REFERENCES warehouses(warehouse_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_delivery_date DATE NOT NULL,
    actual_delivery_date DATE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'pending' CHECK (order_status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled')),
    total_amount NUMERIC(12, 2) NOT NULL CHECK (total_amount >= 0),
    discount_percentage NUMERIC(5, 2) DEFAULT 0 CHECK (discount_percentage >= 0 AND discount_percentage <= 100),
    shipping_cost NUMERIC(10, 2) DEFAULT 0 CHECK (shipping_cost >= 0),
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_details (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL CHECK (unit_price_at_purchase >= 0),
    line_total NUMERIC(12, 2) NOT NULL CHECK (line_total >= 0),
    discount_amount NUMERIC(10, 2) DEFAULT 0 CHECK (discount_amount >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    record_id INTEGER NOT NULL,
    operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45)
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_inventory_warehouse ON inventory(warehouse_id);
CREATE INDEX idx_customers_email ON customers(email_address);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_details_order ON order_details(order_id);
CREATE INDEX idx_order_details_product ON order_details(product_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name, record_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_details TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;

GRANT USAGE ON SEQUENCE categories_category_id_seq TO app_user;
GRANT USAGE ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE ON SEQUENCE warehouses_warehouse_id_seq TO app_user;
GRANT USAGE ON SEQUENCE inventory_inventory_id_seq TO app_user;
GRANT USAGE ON SEQUENCE customers_customer_id_seq TO app_user;
GRANT USAGE ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE ON SEQUENCE order_details_order_detail_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_log_id_seq TO app_user;

GRANT SELECT ON categories TO readonly_user;
GRANT SELECT ON products TO readonly_user;
GRANT SELECT ON warehouses TO readonly_user;
GRANT SELECT ON inventory TO readonly_user;
GRANT SELECT ON customers TO readonly_user;
GRANT SELECT ON orders TO readonly_user;
GRANT SELECT ON order_details TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER TABLE categories OWNER TO admin_user;
ALTER TABLE products OWNER TO admin_user;
ALTER TABLE warehouses OWNER TO admin_user;
ALTER TABLE inventory OWNER TO admin_user;
ALTER TABLE customers OWNER TO admin_user;
ALTER TABLE orders OWNER TO admin_user;
ALTER TABLE order_details OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;