DROP DATABASE IF EXISTS enterprise_analytics;
CREATE DATABASE enterprise_analytics;
DROP USER IF EXISTS analytics_admin;
DROP USER IF EXISTS data_scientist;
DROP USER IF EXISTS report_viewer;
CREATE USER analytics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_scientist WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP SCHEMA IF EXISTS analytics;
DROP SCHEMA IF EXISTS reporting;
DROP SCHEMA IF EXISTS staging;
CREATE SCHEMA analytics;
CREATE SCHEMA reporting;
CREATE SCHEMA staging;
CREATE TABLE analytics.customers (
  customer_id SERIAL PRIMARY KEY,
  customer_name VARCHAR(255) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  country_code CHAR(2),
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE analytics.products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  sku VARCHAR(50) UNIQUE NOT NULL,
  category_name VARCHAR(100) NOT NULL,
  subcategory_name VARCHAR(100),
  unit_price NUMERIC(12, 2) NOT NULL,
  cost_price NUMERIC(12, 2),
  stock_quantity INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  supplier_id INTEGER,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE analytics.orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES analytics.customers(customer_id),
  order_date DATE NOT NULL,
  delivery_date DATE,
  order_status VARCHAR(50) NOT NULL,
  total_amount NUMERIC(14, 2),
  discount_percentage NUMERIC(5, 2) DEFAULT 0,
  tax_amount NUMERIC(12, 2),
  shipping_cost NUMERIC(10, 2),
  payment_method VARCHAR(50),
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE analytics.order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES analytics.orders(order_id),
  product_id INTEGER NOT NULL REFERENCES analytics.products(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price NUMERIC(12, 2) NOT NULL,
  discount_amount NUMERIC(12, 2) DEFAULT 0,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE analytics.inventory_transactions (
  transaction_id BIGSERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES analytics.products(product_id),
  transaction_type VARCHAR(50) NOT NULL,
  quantity_change INTEGER NOT NULL,
  previous_quantity INTEGER,
  new_quantity INTEGER,
  reference_order_id INTEGER,
  reference_notes TEXT,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE staging.raw_customer_imports (
  import_id BIGSERIAL PRIMARY KEY,
  source_system VARCHAR(100) NOT NULL,
  source_record_id VARCHAR(255),
  raw_data TEXT NOT NULL,
  import_status VARCHAR(50) DEFAULT 'PENDING',
  error_message TEXT,
  processed_customer_id INTEGER,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  processed_timestamp TIMESTAMP
);
CREATE TABLE staging.data_quality_checks (
  check_id BIGSERIAL PRIMARY KEY,
  check_name VARCHAR(255) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  column_names TEXT[],
  rule_expression TEXT,
  total_records_checked BIGINT DEFAULT 0,
  records_passed BIGINT DEFAULT 0,
  records_failed BIGINT DEFAULT 0,
  check_execution_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE reporting.daily_sales_summary (
  summary_id BIGSERIAL PRIMARY KEY,
  summary_date DATE NOT NULL,
  total_orders_count BIGINT,
  total_revenue NUMERIC(16, 2),
  total_discount_given NUMERIC(14, 2),
  total_tax_collected NUMERIC(14, 2),
  total_shipping_cost NUMERIC(14, 2),
  average_order_value NUMERIC(12, 2),
  distinct_customers_count BIGINT,
  distinct_products_sold BIGINT,
  generated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE reporting.monthly_performance_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  metric_year INTEGER NOT NULL,
  metric_month INTEGER NOT NULL,
  category_name VARCHAR(100) NOT NULL,
  units_sold BIGINT,
  revenue_generated NUMERIC(16, 2),
  average_category_margin NUMERIC(7, 2),
  top_product_sku VARCHAR(50),
  top_product_units BIGINT,
  generated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT CONNECT ON DATABASE enterprise_analytics TO analytics_admin;
GRANT CONNECT ON DATABASE enterprise_analytics TO data_scientist;
GRANT CONNECT ON DATABASE enterprise_analytics TO report_viewer;
GRANT USAGE ON SCHEMA analytics TO analytics_admin;
GRANT USAGE ON SCHEMA analytics TO data_scientist;
GRANT USAGE ON SCHEMA analytics TO report_viewer;
GRANT USAGE ON SCHEMA reporting TO analytics_admin;
GRANT USAGE ON SCHEMA reporting TO data_scientist;
GRANT USAGE ON SCHEMA reporting TO report_viewer;
GRANT USAGE ON SCHEMA staging TO analytics_admin;
GRANT USAGE ON SCHEMA staging TO data_scientist;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO analytics_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting TO analytics_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA staging TO analytics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA analytics TO data_scientist;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA staging TO data_scientist;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO data_scientist;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO report_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO report_viewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO data_scientist;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting TO analytics_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting TO data_scientist;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA staging TO analytics_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA staging TO data_scientist;
CREATE INDEX idx_customers_email ON analytics.customers(email_address);
CREATE INDEX idx_customers_active ON analytics.customers(is_active);
CREATE INDEX idx_orders_customer ON analytics.orders(customer_id);
CREATE INDEX idx_orders_date ON analytics.orders(order_date);
CREATE INDEX idx_orders_status ON analytics.orders(order_status);
CREATE INDEX idx_order_items_order ON analytics.order_items(order_id);
CREATE INDEX idx_order_items_product ON analytics.order_items(product_id);
CREATE INDEX idx_products_sku ON analytics.products(sku);
CREATE INDEX idx_products_category ON analytics.products(category_name);
CREATE INDEX idx_inventory_product ON analytics.inventory_transactions(product_id);
CREATE INDEX idx_inventory_type ON analytics.inventory_transactions(transaction_type);
CREATE INDEX idx_staging_import_status ON staging.raw_customer_imports(import_status);
CREATE INDEX idx_staging_created ON staging.raw_customer_imports(created_timestamp);
CREATE INDEX idx_daily_sales_date ON reporting.daily_sales_summary(summary_date);
CREATE INDEX idx_monthly_metrics_period ON reporting.monthly_performance_metrics(metric_year, metric_month);
ALTER TABLE analytics.customers OWNER TO analytics_admin;
ALTER TABLE analytics.products OWNER TO analytics_admin;
ALTER TABLE analytics.orders OWNER TO analytics_admin;
ALTER TABLE analytics.order_items OWNER TO analytics_admin;
ALTER TABLE analytics.inventory_transactions OWNER TO analytics_admin;
ALTER TABLE staging.raw_customer_imports OWNER TO analytics_admin;
ALTER TABLE staging.data_quality_checks OWNER TO analytics_admin;
ALTER TABLE reporting.daily_sales_summary OWNER TO analytics_admin;
ALTER TABLE reporting.monthly_performance_metrics OWNER TO analytics_admin;