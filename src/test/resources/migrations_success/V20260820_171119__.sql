DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE migration_db TO migration_admin;
GRANT CONNECT ON DATABASE migration_db TO migration_user;
GRANT CONNECT ON DATABASE migration_db TO migration_readonly;

CREATE SCHEMA IF NOT EXISTS application_schema;
CREATE SCHEMA IF NOT EXISTS audit_schema;
CREATE SCHEMA IF NOT EXISTS reporting_schema;

GRANT USAGE ON SCHEMA application_schema TO migration_admin;
GRANT USAGE ON SCHEMA application_schema TO migration_user;
GRANT USAGE ON SCHEMA audit_schema TO migration_admin;
GRANT USAGE ON SCHEMA audit_schema TO migration_readonly;
GRANT USAGE ON SCHEMA reporting_schema TO migration_readonly;

DROP TABLE IF EXISTS application_schema.customers;
CREATE TABLE application_schema.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    customer_email VARCHAR(255) UNIQUE NOT NULL,
    customer_phone VARCHAR(20),
    customer_address_line1 VARCHAR(255),
    customer_address_line2 VARCHAR(255),
    customer_city VARCHAR(100),
    customer_state VARCHAR(50),
    customer_postal_code VARCHAR(20),
    customer_country VARCHAR(100),
    customer_registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    customer_credit_limit NUMERIC(12, 2) DEFAULT 0.00
);

DROP TABLE IF EXISTS application_schema.products;
CREATE TABLE application_schema.products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    product_sku VARCHAR(100) UNIQUE NOT NULL,
    product_category VARCHAR(100),
    product_subcategory VARCHAR(100),
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2),
    stock_quantity INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    product_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    product_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    supplier_id BIGINT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_in_kg NUMERIC(8, 3),
    dimensions_length NUMERIC(8, 2),
    dimensions_width NUMERIC(8, 2),
    dimensions_height NUMERIC(8, 2)
);

DROP TABLE IF EXISTS application_schema.orders;
CREATE TABLE application_schema.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES application_schema.customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) CHECK (order_status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled')),
    order_total_amount NUMERIC(12, 2) NOT NULL,
    order_tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    order_shipping_amount NUMERIC(10, 2) DEFAULT 0.00,
    order_discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_address_line1 VARCHAR(255),
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(50),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    shipping_method VARCHAR(100),
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    payment_status VARCHAR(50) CHECK (payment_status IN ('pending', 'completed', 'failed', 'refunded')),
    notes TEXT,
    order_created_by VARCHAR(100),
    order_last_modified_by VARCHAR(100),
    order_last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS application_schema.order_line_items;
CREATE TABLE application_schema.order_line_items (
    order_line_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES application_schema.orders(order_id),
    product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
    line_quantity INTEGER NOT NULL CHECK (line_quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    line_total_amount NUMERIC(12, 2) NOT NULL,
    line_discount_percent NUMERIC(5, 2) DEFAULT 0.00,
    line_discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    line_item_notes TEXT,
    line_item_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS application_schema.inventory_transactions;
CREATE TABLE application_schema.inventory_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
    transaction_type VARCHAR(50) CHECK (transaction_type IN ('purchase', 'sale', 'adjustment', 'return', 'transfer')),
    transaction_quantity INTEGER NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reference_order_id BIGINT,
    warehouse_location VARCHAR(100),
    transaction_notes TEXT,
    created_by VARCHAR(100),
    transaction_reference_code VARCHAR(100) UNIQUE
);

DROP TABLE IF EXISTS audit_schema.audit_log;
CREATE TABLE audit_schema.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id BIGINT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    change_reason TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

DROP TABLE IF EXISTS reporting_schema.sales_summary;
CREATE TABLE reporting_schema.sales_summary (
    summary_id BIGSERIAL PRIMARY KEY,
    summary_date DATE NOT NULL,
    total_orders INTEGER,
    total_order_amount NUMERIC(14, 2),
    total_revenue NUMERIC(14, 2),
    average_order_value NUMERIC(12, 2),
    number_of_customers INTEGER,
    new_customers_count INTEGER,
    returned_items_count INTEGER,
    cancelled_orders_count INTEGER,
    summary_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    summary_last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS reporting_schema.customer_analytics;
CREATE TABLE reporting_schema.customer_analytics (
    analytics_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES application_schema.customers(customer_id),
    lifetime_value NUMERIC(14, 2),
    total_orders_placed INTEGER,
    first_order_date DATE,
    last_order_date DATE,
    average_order_frequency_days INTEGER,
    total_items_purchased INTEGER,
    preferred_category VARCHAR(100),
    preferred_product_id BIGINT,
    customer_segment VARCHAR(50),
    analytics_calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON application_schema.customers(customer_email);
CREATE INDEX idx_customers_registration_date ON application_schema.customers(customer_registration_date);
CREATE INDEX idx_products_sku ON application_schema.products(product_sku);
CREATE INDEX idx_products_category ON application_schema.products(product_category);
CREATE INDEX idx_orders_customer_id ON application_schema.orders(customer_id);
CREATE INDEX idx_orders_order_date ON application_schema.orders(order_date);
CREATE INDEX idx_orders_status ON application_schema.orders(order_status);
CREATE INDEX idx_order_line_items_order_id ON application_schema.order_line_items(order_id);
CREATE INDEX idx_order_line_items_product_id ON application_schema.order_line_items(product_id);
CREATE INDEX idx_inventory_transactions_product_id ON application_schema.inventory_transactions(product_id);
CREATE INDEX idx_audit_log_table_name ON audit_schema.audit_log(table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_schema.audit_log(changed_at);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA application_schema TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA application_schema TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA application_schema TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA application_schema TO migration_user;
GRANT SELECT ON ALL TABLES IN SCHEMA application_schema TO migration_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_schema TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO migration_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting_schema TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO migration_readonly;

INSERT INTO application_schema.customers (customer_name, customer_email, customer_phone, customer_city, customer_country, customer_credit_limit) VALUES ('John Smith', 'john.smith@example.com', '+1-555-0101', 'New York', 'United States', 5000.00);
INSERT INTO application_schema.customers (customer_name, customer_email, customer_phone, customer_city, customer_country, customer_credit_limit) VALUES ('Maria Garcia', 'maria.garcia@example.com', '+1-555-0102', 'Los Angeles', 'United States', 7500.00);
INSERT INTO application_schema.customers (customer_name, customer_email, customer_phone, customer_city, customer_country, customer_credit_limit) VALUES ('Chen Wei', 'chen.wei@example.com', '+86-10-5555-0103', 'Beijing', 'China', 10000.00);

INSERT INTO application_schema.products (product_name, product_sku, product_category, unit_price, cost_price, stock_quantity, supplier_id) VALUES ('Wireless Mouse', 'SKU-MOUSE-001', 'Electronics', 25.99, 12.50, 150, 1);
INSERT INTO application_schema.products (product_name, product_sku, product_category, unit_price, cost_price, stock_quantity, supplier_id) VALUES ('USB Type-C Cable', 'SKU-CABLE-001', 'Electronics', 12.99, 5.00, 500, 1);
INSERT INTO application_schema.products (product_name, product_sku, product_category, unit_price, cost_price, stock_quantity, supplier_id) VALUES ('Mechanical Keyboard', 'SKU-KEYBOARD-001', 'Electronics', 79.99, 40.00, 75, 2);

INSERT INTO application_schema.orders (customer_id, order_status, order_total_amount, order_tax_amount, payment_status) VALUES (1, 'delivered', 389.97, 30.00, 'completed');
INSERT INTO application_schema.orders (customer_id, order_status, order_total_amount, order_tax_amount, payment_status) VALUES (2, 'shipped', 186.97, 14.50, 'completed');

INSERT INTO application_schema.order_line_items (order_id, product_id, line_quantity, unit_price, line_total_amount) VALUES (1, 1, 10, 25.99, 259.90);
INSERT INTO application_schema.order_line_items (order_id, product_id, line_quantity, unit_price, line_total_amount) VALUES (1, 2, 5, 25.99, 129.95);
INSERT INTO application_schema.order_line_items (order_id, product_id, line_quantity, unit_price, line_total_amount) VALUES (2, 3, 2, 79.99, 159.98);