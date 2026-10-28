DROP USER IF EXISTS app_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS readonly_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS transaction_logs;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS user_preferences;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation >= 0),
  manager_contact VARCHAR(100),
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE
);
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(150) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  street_address VARCHAR(200),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  account_created_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_updated_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  customer_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE'
);
CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0),
  cost_price NUMERIC(10, 2) NOT NULL CHECK (cost_price > 0),
  supplier_name VARCHAR(150),
  product_category VARCHAR(100),
  manufacture_date DATE,
  expiry_date DATE,
  is_available BOOLEAN NOT NULL DEFAULT TRUE,
  weight_in_kg NUMERIC(8, 3),
  dimension_length_cm NUMERIC(10, 2),
  dimension_width_cm NUMERIC(10, 2),
  dimension_height_cm NUMERIC(10, 2)
);
CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_placed_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  order_shipped_date TIMESTAMP,
  order_delivery_date TIMESTAMP,
  total_order_amount NUMERIC(12, 2) NOT NULL CHECK (total_order_amount >= 0),
  delivery_address_street VARCHAR(200),
  delivery_address_city VARCHAR(100),
  delivery_address_postal_code VARCHAR(20),
  delivery_address_country VARCHAR(100),
  order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
  payment_method VARCHAR(50),
  notes TEXT
);
CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
  unit_price_at_purchase NUMERIC(10, 2) NOT NULL CHECK (unit_price_at_purchase > 0),
  discount_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0 CHECK (discount_percentage >= 0 AND discount_percentage <= 100),
  item_subtotal NUMERIC(12, 2) NOT NULL CHECK (item_subtotal >= 0),
  tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0 CHECK (tax_amount >= 0),
  item_total NUMERIC(12, 2) NOT NULL CHECK (item_total >= 0)
);
CREATE TABLE product_inventory (
  inventory_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL UNIQUE REFERENCES products(product_id),
  warehouse_location VARCHAR(255),
  quantity_in_stock INTEGER NOT NULL CHECK (quantity_in_stock >= 0),
  reorder_level INTEGER NOT NULL CHECK (reorder_level > 0),
  last_stock_check_date DATE NOT NULL DEFAULT CURRENT_DATE,
  inventory_notes TEXT
);
CREATE TABLE user_preferences (
  preference_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL UNIQUE REFERENCES customers(customer_id),
  preferred_language VARCHAR(50) NOT NULL DEFAULT 'en_US',
  theme_preference VARCHAR(50) NOT NULL DEFAULT 'light',
  notification_email_enabled BOOLEAN NOT NULL DEFAULT TRUE,
  notification_sms_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  newsletter_subscription BOOLEAN NOT NULL DEFAULT FALSE,
  two_factor_authentication_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  last_preference_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_records (
  audit_record_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  performed_by VARCHAR(100),
  action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);
CREATE TABLE transaction_logs (
  transaction_log_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  transaction_amount NUMERIC(12, 2) NOT NULL,
  transaction_currency VARCHAR(10) NOT NULL DEFAULT 'USD',
  transaction_status VARCHAR(50) NOT NULL,
  transaction_type VARCHAR(50) NOT NULL,
  payment_gateway_reference VARCHAR(255),
  processing_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  completion_timestamp TIMESTAMP,
  error_message TEXT,
  retry_count INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_customers_email ON customers(email_address);
CREATE INDEX idx_customers_account_created ON customers(account_created_timestamp);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_placed_date ON orders(order_placed_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_category ON products(product_category);
CREATE INDEX idx_products_availability ON products(is_available);
CREATE INDEX idx_product_inventory_quantity ON product_inventory(quantity_in_stock);
CREATE INDEX idx_audit_records_table_action ON audit_records(table_name, action_type);
CREATE INDEX idx_audit_records_timestamp ON audit_records(action_timestamp);
CREATE INDEX idx_transaction_logs_order_id ON transaction_logs(order_id);
CREATE INDEX idx_transaction_logs_status ON transaction_logs(transaction_status);
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;