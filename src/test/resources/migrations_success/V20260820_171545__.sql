DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS application_schema;
CREATE SCHEMA IF NOT EXISTS reporting_schema;
CREATE SCHEMA IF NOT EXISTS audit_schema;
GRANT USAGE ON SCHEMA application_schema TO app_user;
GRANT USAGE ON SCHEMA application_schema TO readonly_user;
GRANT USAGE ON SCHEMA application_schema TO admin_user;
GRANT USAGE ON SCHEMA reporting_schema TO readonly_user;
GRANT USAGE ON SCHEMA reporting_schema TO admin_user;
GRANT USAGE ON SCHEMA audit_schema TO admin_user;
DROP TABLE IF EXISTS application_schema.order_items CASCADE;
DROP TABLE IF EXISTS application_schema.invoices CASCADE;
DROP TABLE IF EXISTS application_schema.orders CASCADE;
DROP TABLE IF EXISTS application_schema.products CASCADE;
DROP TABLE IF EXISTS application_schema.customers CASCADE;
DROP TABLE IF EXISTS reporting_schema.product_performance CASCADE;
DROP TABLE IF EXISTS reporting_schema.sales_summary CASCADE;
DROP TABLE IF EXISTS audit_schema.transaction_log CASCADE;
CREATE TABLE application_schema.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    customer_email VARCHAR(255) UNIQUE NOT NULL,
    customer_phone VARCHAR(20),
    country_code VARCHAR(5) NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_status VARCHAR(50) DEFAULT 'active',
    is_verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE application_schema.products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL UNIQUE,
    product_description TEXT,
    product_category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity BIGINT DEFAULT 0,
    reorder_level BIGINT DEFAULT 10,
    supplier_id BIGINT,
    creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE application_schema.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES application_schema.customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(12, 2) NOT NULL,
    payment_method VARCHAR(50),
    shipping_address TEXT,
    delivery_date TIMESTAMP,
    notes TEXT,
    created_by VARCHAR(100),
    processed_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application_schema.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES application_schema.orders(order_id),
    product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
    quantity BIGINT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0,
    line_total NUMERIC(12, 2),
    added_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application_schema.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES application_schema.orders(order_id),
    invoice_number VARCHAR(50) UNIQUE NOT NULL,
    invoice_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP NOT NULL,
    invoice_status VARCHAR(50) DEFAULT 'draft',
    subtotal NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0,
    total_due NUMERIC(12, 2) NOT NULL,
    paid_amount NUMERIC(12, 2) DEFAULT 0,
    payment_date TIMESTAMP,
    notes TEXT
);
CREATE TABLE audit_schema.transaction_log (
    transaction_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    user_performing_action VARCHAR(100),
    timestamp_of_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    affected_record_id BIGINT
);
CREATE TABLE reporting_schema.sales_summary (
    summary_id BIGSERIAL PRIMARY KEY,
    summary_date DATE NOT NULL,
    total_sales NUMERIC(12, 2) DEFAULT 0,
    total_orders BIGINT DEFAULT 0,
    total_customers BIGINT DEFAULT 0,
    average_order_value NUMERIC(12, 2) DEFAULT 0,
    last_refreshed TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE reporting_schema.product_performance (
    performance_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
    units_sold BIGINT DEFAULT 0,
    revenue_generated NUMERIC(12, 2) DEFAULT 0,
    average_rating NUMERIC(3, 2) DEFAULT 0,
    report_period VARCHAR(50),
    last_calculated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_customers_email ON application_schema.customers(customer_email);
CREATE INDEX idx_customers_country ON application_schema.customers(country_code);
CREATE INDEX idx_orders_customer ON application_schema.orders(customer_id);
CREATE INDEX idx_orders_status ON application_schema.orders(order_status);
CREATE INDEX idx_orders_date ON application_schema.orders(order_date);
CREATE INDEX idx_order_items_order ON application_schema.order_items(order_id);
CREATE INDEX idx_order_items_product ON application_schema.order_items(product_id);
CREATE INDEX idx_invoices_order ON application_schema.invoices(order_id);
CREATE INDEX idx_invoices_status ON application_schema.invoices(invoice_status);
CREATE INDEX idx_products_category ON application_schema.products(product_category);
CREATE INDEX idx_products_active ON application_schema.products(is_active);
CREATE INDEX idx_transaction_log_table ON audit_schema.transaction_log(table_name);
CREATE INDEX idx_transaction_log_timestamp ON audit_schema.transaction_log(timestamp_of_action);
CREATE INDEX idx_transaction_log_user ON audit_schema.transaction_log(user_performing_action);
CREATE INDEX idx_sales_summary_date ON reporting_schema.sales_summary(summary_date);
CREATE INDEX idx_product_performance_product ON reporting_schema.product_performance(product_id);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA application_schema TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA application_schema TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA application_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_schema TO admin_user;
GRANT USAGE, CREATE ON SCHEMA application_schema TO app_user;
GRANT USAGE, CREATE ON SCHEMA reporting_schema TO admin_user;
GRANT USAGE, CREATE ON SCHEMA audit_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA application_schema TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA application_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA audit_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA reporting_schema TO admin_user;
INSERT INTO application_schema.customers (customer_name, customer_email, customer_phone, country_code, customer_status, is_verified) VALUES
    ('John Enterprises Ltd', 'john.enterprises@company.com', '+1-555-0101', 'US', 'active', TRUE),
    ('Maria International GmbH', 'maria.intl@business.de', '+49-30-12345678', 'DE', 'active', TRUE),
    ('Chen Manufacturing Corp', 'chen.mfg@industrial.cn', '+86-10-98765432', 'CN', 'pending', FALSE);
INSERT INTO application_schema.products (product_name, product_description, product_category, unit_price, stock_quantity, reorder_level, supplier_id, is_active) VALUES
    ('Advanced Processing Unit', 'High-performance computing processor for enterprise servers', 'Electronics', 1299.99, 150, 25, 1, TRUE),
    ('Industrial Grade Hydraulic Pump', 'Heavy-duty pump suitable for construction and manufacturing', 'Machinery', 4599.50, 45, 10, 2, TRUE),
    ('Premium Stainless Steel Fasteners', 'Corrosion-resistant fastening solutions for marine applications', 'Hardware', 24.75, 5000, 500, 3, TRUE),
    ('Synthetic Lubrication Oil', 'Extended-life lubricant for high-temperature industrial equipment', 'Chemicals', 89.99, 2000, 200, 4, TRUE);
INSERT INTO application_schema.orders (customer_id, order_status, total_amount, payment_method, shipping_address, created_by) VALUES
    (1, 'confirmed', 15899.88, 'bank_transfer', '123 Business Avenue, New York, NY 10001', 'sales_rep_001'),
    (2, 'shipped', 4624.25, 'credit_card', '456 Industrial Park, Berlin, DE 10115', 'sales_rep_002'),
    (3, 'pending', 124.75, 'purchase_order', '789 Technology Hub, Shanghai, CN 200001', 'sales_rep_003');
INSERT INTO application_schema.order_items (order_id, product_id, quantity, unit_price, discount_percentage, line_total) VALUES
    (1, 1, 12, 1299.99, 5, 14799.88),
    (2, 2, 1, 4599.50, 0, 4599.50),
    (3, 3, 5, 24.75, 0, 123.75),
    (1, 4, 50, 89.99, 10, 4049.55);
INSERT INTO application_schema.invoices (order_id, invoice_number, due_date, invoice_status, subtotal, tax_amount, total_due, paid_amount) VALUES
    (1, 'INV-2024-001', CURRENT_TIMESTAMP + INTERVAL '30 days', 'issued', 15899.88, 2385.98, 18285.86, 0),
    (2, 'INV-2024-002', CURRENT_TIMESTAMP + INTERVAL '45 days', 'draft', 4624.25, 693.64, 5317.89, 0),
    (3, 'INV-2024-003', CURRENT_TIMESTAMP + INTERVAL '30 days', 'draft', 124.75, 18.71, 143.46, 0);
INSERT INTO reporting_schema.sales_summary (summary_date, total_sales, total_orders, total_customers, average_order_value) VALUES
    (CURRENT_DATE - INTERVAL '1 day', 20748.88, 3, 3, 6916.29),
    (CURRENT_DATE - INTERVAL '2 days', 15500.00, 2, 2, 7750.00),
    (CURRENT_DATE - INTERVAL '3 days', 8900.50, 1, 1, 8900.50);
INSERT INTO reporting_schema.product_performance (product_id, units_sold, revenue_generated, average_rating, report_period) VALUES
    (1, 12, 15899.88, 4.75, 'Q1-2024'),
    (2, 1, 4599.50, 4.50, 'Q1-2024'),
    (3, 5, 123.75, 4.80, 'Q1-2024'),
    (4, 50, 4499.50, 4.60, 'Q1-2024');