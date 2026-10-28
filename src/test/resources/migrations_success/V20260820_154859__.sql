DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
CREATE SCHEMA IF NOT EXISTS app_schema;
CREATE SCHEMA IF NOT EXISTS audit_schema;
CREATE SCHEMA IF NOT EXISTS reporting_schema;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS reporting_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO audit_user;
GRANT CONNECT ON DATABASE complex_migration_db TO reporting_user;
GRANT USAGE ON SCHEMA app_schema TO app_user;
GRANT USAGE ON SCHEMA audit_schema TO audit_user;
GRANT USAGE ON SCHEMA reporting_schema TO reporting_user;
DROP TABLE IF EXISTS app_schema.customers;
CREATE TABLE app_schema.customers (
  customer_id BIGSERIAL PRIMARY KEY,
  customer_name VARCHAR(255) NOT NULL,
  customer_email VARCHAR(255) NOT NULL UNIQUE,
  customer_phone VARCHAR(20),
  customer_country VARCHAR(100),
  customer_city VARCHAR(100),
  customer_postal_code VARCHAR(20),
  customer_street_address VARCHAR(255),
  customer_registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  customer_last_login TIMESTAMP,
  customer_is_active BOOLEAN DEFAULT TRUE,
  customer_verification_status VARCHAR(50) DEFAULT 'pending'
);
DROP TABLE IF EXISTS app_schema.products;
CREATE TABLE app_schema.products (
  product_id BIGSERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  product_sku VARCHAR(100) NOT NULL UNIQUE,
  product_category VARCHAR(100),
  product_subcategory VARCHAR(100),
  product_price NUMERIC(12, 2) NOT NULL,
  product_cost NUMERIC(12, 2),
  product_stock_quantity INTEGER DEFAULT 0,
  product_reorder_level INTEGER DEFAULT 10,
  product_supplier_id BIGINT,
  product_is_available BOOLEAN DEFAULT TRUE,
  product_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  product_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.orders;
CREATE TABLE app_schema.orders (
  order_id BIGSERIAL PRIMARY KEY,
  order_customer_id BIGINT NOT NULL REFERENCES app_schema.customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  order_total_amount NUMERIC(12, 2) NOT NULL,
  order_tax_amount NUMERIC(12, 2) DEFAULT 0,
  order_shipping_amount NUMERIC(12, 2) DEFAULT 0,
  order_discount_amount NUMERIC(12, 2) DEFAULT 0,
  order_status VARCHAR(50) DEFAULT 'pending',
  order_payment_method VARCHAR(50),
  order_shipping_address TEXT,
  order_billing_address TEXT,
  order_estimated_delivery TIMESTAMP,
  order_actual_delivery TIMESTAMP,
  order_notes TEXT,
  order_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.order_items;
CREATE TABLE app_schema.order_items (
  order_item_id BIGSERIAL PRIMARY KEY,
  order_item_order_id BIGINT NOT NULL REFERENCES app_schema.orders(order_id),
  order_item_product_id BIGINT NOT NULL REFERENCES app_schema.products(product_id),
  order_item_quantity INTEGER NOT NULL,
  order_item_unit_price NUMERIC(12, 2) NOT NULL,
  order_item_discount_percentage NUMERIC(5, 2) DEFAULT 0,
  order_item_total_price NUMERIC(12, 2) NOT NULL
);
DROP TABLE IF EXISTS app_schema.inventory_transactions;
CREATE TABLE app_schema.inventory_transactions (
  transaction_id BIGSERIAL PRIMARY KEY,
  transaction_product_id BIGINT NOT NULL REFERENCES app_schema.products(product_id),
  transaction_type VARCHAR(50) NOT NULL,
  transaction_quantity INTEGER NOT NULL,
  transaction_reference_id BIGINT,
  transaction_notes TEXT,
  transaction_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS audit_schema.audit_log;
CREATE TABLE audit_schema.audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  audit_table_name VARCHAR(100) NOT NULL,
  audit_operation VARCHAR(20) NOT NULL,
  audit_user_name VARCHAR(100),
  audit_record_id BIGINT,
  audit_old_values TEXT,
  audit_new_values TEXT,
  audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  audit_ip_address VARCHAR(45)
);
DROP TABLE IF EXISTS audit_schema.login_history;
CREATE TABLE audit_schema.login_history (
  login_id BIGSERIAL PRIMARY KEY,
  login_user_id BIGINT NOT NULL,
  login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  login_ip_address VARCHAR(45),
  login_user_agent TEXT,
  login_success BOOLEAN DEFAULT TRUE,
  login_failure_reason VARCHAR(255)
);
DROP TABLE IF EXISTS reporting_schema.sales_summary;
CREATE TABLE reporting_schema.sales_summary (
  summary_id BIGSERIAL PRIMARY KEY,
  summary_date DATE NOT NULL,
  summary_total_orders BIGINT DEFAULT 0,
  summary_total_revenue NUMERIC(14, 2) DEFAULT 0,
  summary_total_customers BIGINT DEFAULT 0,
  summary_average_order_value NUMERIC(12, 2) DEFAULT 0,
  summary_unique_products_sold BIGINT DEFAULT 0,
  summary_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS reporting_schema.product_performance;
CREATE TABLE reporting_schema.product_performance (
  performance_id BIGSERIAL PRIMARY KEY,
  performance_product_id BIGINT NOT NULL REFERENCES app_schema.products(product_id),
  performance_month_year DATE NOT NULL,
  performance_units_sold BIGINT DEFAULT 0,
  performance_revenue NUMERIC(14, 2) DEFAULT 0,
  performance_profit NUMERIC(14, 2) DEFAULT 0,
  performance_rank_in_category INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA app_schema TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA app_schema TO audit_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app_schema TO reporting_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA audit_schema TO audit_user;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA reporting_schema TO audit_user;
GRANT USAGE, CREATE ON SCHEMA app_schema TO app_user;
GRANT USAGE, CREATE ON SCHEMA audit_schema TO audit_user;
GRANT USAGE ON SCHEMA reporting_schema TO reporting_user;
ALTER TABLE app_schema.customers OWNER TO app_user;
ALTER TABLE app_schema.products OWNER TO app_user;
ALTER TABLE app_schema.orders OWNER TO app_user;
ALTER TABLE app_schema.order_items OWNER TO app_user;
ALTER TABLE app_schema.inventory_transactions OWNER TO app_user;
ALTER TABLE audit_schema.audit_log OWNER TO audit_user;
ALTER TABLE audit_schema.login_history OWNER TO audit_user;
ALTER TABLE reporting_schema.sales_summary OWNER TO reporting_user;
ALTER TABLE reporting_schema.product_performance OWNER TO reporting_user;
CREATE INDEX idx_customers_email ON app_schema.customers(customer_email);
CREATE INDEX idx_customers_active ON app_schema.customers(customer_is_active);
CREATE INDEX idx_products_category ON app_schema.products(product_category);
CREATE INDEX idx_products_sku ON app_schema.products(product_sku);
CREATE INDEX idx_orders_customer ON app_schema.orders(order_customer_id);
CREATE INDEX idx_orders_date ON app_schema.orders(order_date);
CREATE INDEX idx_orders_status ON app_schema.orders(order_status);
CREATE INDEX idx_order_items_order ON app_schema.order_items(order_item_order_id);
CREATE INDEX idx_order_items_product ON app_schema.order_items(order_item_product_id);
CREATE INDEX idx_inventory_product ON app_schema.inventory_transactions(transaction_product_id);
CREATE INDEX idx_inventory_timestamp ON app_schema.inventory_transactions(transaction_timestamp);
CREATE INDEX idx_audit_table ON audit_schema.audit_log(audit_table_name);
CREATE INDEX idx_audit_timestamp ON audit_schema.audit_log(audit_timestamp);
CREATE INDEX idx_login_user ON audit_schema.login_history(login_user_id);
CREATE INDEX idx_login_timestamp ON audit_schema.login_history(login_timestamp);
CREATE INDEX idx_sales_date ON reporting_schema.sales_summary(summary_date);
CREATE INDEX idx_product_perf_month ON reporting_schema.product_performance(performance_month_year);