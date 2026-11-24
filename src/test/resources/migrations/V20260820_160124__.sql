DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO readonly_user;
GRANT CONNECT ON DATABASE complex_migration_db TO admin_user;

CREATE SCHEMA IF NOT EXISTS business_schema;
CREATE SCHEMA IF NOT EXISTS analytics_schema;
CREATE SCHEMA IF NOT EXISTS archive_schema;

GRANT USAGE ON SCHEMA business_schema TO app_user;
GRANT USAGE ON SCHEMA business_schema TO readonly_user;
GRANT USAGE ON SCHEMA business_schema TO admin_user;
GRANT USAGE ON SCHEMA analytics_schema TO app_user;
GRANT USAGE ON SCHEMA analytics_schema TO readonly_user;
GRANT USAGE ON SCHEMA analytics_schema TO admin_user;
GRANT USAGE ON SCHEMA archive_schema TO admin_user;

CREATE TABLE IF NOT EXISTS business_schema.customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_login_date TIMESTAMP WITH TIME ZONE,
  customer_status VARCHAR(50) DEFAULT 'active',
  is_premium_member BOOLEAN DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS business_schema.suppliers (
  supplier_id SERIAL PRIMARY KEY,
  supplier_name VARCHAR(255) NOT NULL UNIQUE,
  contact_person_name VARCHAR(100) NOT NULL,
  contact_email VARCHAR(255) NOT NULL,
  contact_phone VARCHAR(20) NOT NULL,
  supplier_address VARCHAR(500),
  city_name VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country_name VARCHAR(100),
  supplier_status VARCHAR(50) DEFAULT 'active',
  created_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS business_schema.products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL UNIQUE,
  product_description TEXT,
  category_name VARCHAR(100) NOT NULL,
  unit_price NUMERIC(12, 2) NOT NULL,
  quantity_in_stock INTEGER NOT NULL DEFAULT 0,
  reorder_level INTEGER NOT NULL DEFAULT 10,
  supplier_id INTEGER REFERENCES business_schema.suppliers(supplier_id),
  date_added TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  date_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS business_schema.orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES business_schema.customers(customer_id),
  order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  required_delivery_date DATE,
  actual_delivery_date DATE,
  order_status VARCHAR(50) DEFAULT 'pending',
  total_order_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
  payment_method VARCHAR(50),
  shipping_address_line VARCHAR(500),
  billing_address_line VARCHAR(500),
  notes_and_comments TEXT
);

CREATE TABLE IF NOT EXISTS business_schema.order_line_items (
  line_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES business_schema.orders(order_id),
  product_id INTEGER NOT NULL REFERENCES business_schema.products(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
  line_item_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS analytics_schema.customer_purchase_history (
  history_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  product_id INTEGER NOT NULL,
  total_purchases_count INTEGER DEFAULT 0,
  total_amount_spent NUMERIC(12, 2) DEFAULT 0.00,
  first_purchase_date TIMESTAMP WITH TIME ZONE,
  most_recent_purchase_date TIMESTAMP WITH TIME ZONE,
  average_order_value NUMERIC(12, 2) DEFAULT 0.00,
  preferred_product_category VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS analytics_schema.sales_metrics_daily (
  metric_id SERIAL PRIMARY KEY,
  metric_date DATE NOT NULL UNIQUE,
  total_orders_count INTEGER DEFAULT 0,
  total_revenue_amount NUMERIC(12, 2) DEFAULT 0.00,
  average_order_value NUMERIC(12, 2) DEFAULT 0.00,
  new_customers_registered INTEGER DEFAULT 0,
  returning_customers_count INTEGER DEFAULT 0,
  top_selling_product_id INTEGER,
  total_items_sold INTEGER DEFAULT 0,
  product_categories_represented INTEGER DEFAULT 0,
  metric_calculated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS archive_schema.archived_orders (
  archived_order_id SERIAL PRIMARY KEY,
  original_order_id INTEGER NOT NULL UNIQUE,
  customer_id INTEGER NOT NULL,
  order_date TIMESTAMP WITH TIME ZONE NOT NULL,
  completion_date TIMESTAMP WITH TIME ZONE NOT NULL,
  order_status VARCHAR(50) NOT NULL,
  total_order_amount NUMERIC(12, 2) NOT NULL,
  archive_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  archive_reason VARCHAR(255)
);

CREATE INDEX IF NOT EXISTS idx_customers_email ON business_schema.customers(email_address);
CREATE INDEX IF NOT EXISTS idx_customers_registration_date ON business_schema.customers(registration_date);
CREATE INDEX IF NOT EXISTS idx_products_category ON business_schema.products(category_name);
CREATE INDEX IF NOT EXISTS idx_products_supplier ON business_schema.products(supplier_id);
CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON business_schema.orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_order_date ON business_schema.orders(order_date);
CREATE INDEX IF NOT EXISTS idx_order_items_order_id ON business_schema.order_line_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product_id ON business_schema.order_line_items(product_id);
CREATE INDEX IF NOT EXISTS idx_purchase_history_customer ON analytics_schema.customer_purchase_history(customer_id);
CREATE INDEX IF NOT EXISTS idx_purchase_history_product ON analytics_schema.customer_purchase_history(product_id);
CREATE INDEX IF NOT EXISTS idx_sales_metrics_date ON analytics_schema.sales_metrics_daily(metric_date);
CREATE INDEX IF NOT EXISTS idx_archived_orders_customer ON archive_schema.archived_orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_archived_orders_original ON archive_schema.archived_orders(original_order_id);

GRANT SELECT ON ALL TABLES IN SCHEMA business_schema TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics_schema TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA business_schema TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA analytics_schema TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA archive_schema TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA business_schema TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics_schema TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA analytics_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA archive_schema TO admin_user;