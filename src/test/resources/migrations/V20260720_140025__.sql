DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS transaction_records;
DROP TABLE IF EXISTS payment_methods;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS organizations;
CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  headquarters_city VARCHAR(100),
  headquarters_country VARCHAR(100),
  founded_year INTEGER,
  employee_count INTEGER,
  annual_revenue NUMERIC(15, 2),
  is_active BOOLEAN DEFAULT true,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT
);
CREATE TABLE product_categories (
  category_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  category_name VARCHAR(200) NOT NULL,
  category_slug VARCHAR(200) NOT NULL,
  parent_category_id INTEGER REFERENCES product_categories(category_id),
  category_description TEXT,
  display_order INTEGER DEFAULT 0,
  is_visible BOOLEAN DEFAULT true,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, category_slug)
);
CREATE TABLE product_inventory (
  product_id SERIAL PRIMARY KEY,
  category_id INTEGER NOT NULL REFERENCES product_categories(category_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  product_sku VARCHAR(100) NOT NULL,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
  cost_price NUMERIC(10, 2) NOT NULL CHECK (cost_price >= 0),
  quantity_in_stock INTEGER NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
  quantity_reserved INTEGER NOT NULL DEFAULT 0 CHECK (quantity_reserved >= 0),
  reorder_level INTEGER NOT NULL DEFAULT 10,
  lead_time_days INTEGER DEFAULT 7,
  weight_kilograms NUMERIC(10, 4),
  dimensions_length_cm NUMERIC(10, 2),
  dimensions_width_cm NUMERIC(10, 2),
  dimensions_height_cm NUMERIC(10, 2),
  supplier_code VARCHAR(100),
  last_restocked_date DATE,
  is_discontinued BOOLEAN DEFAULT false,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, product_sku)
);
CREATE TABLE customer_profiles (
  customer_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  customer_first_name VARCHAR(100) NOT NULL,
  customer_last_name VARCHAR(100) NOT NULL,
  customer_email_address VARCHAR(255) NOT NULL,
  customer_phone_number VARCHAR(20),
  billing_street_address VARCHAR(255),
  billing_city VARCHAR(100),
  billing_state_province VARCHAR(100),
  billing_postal_code VARCHAR(20),
  billing_country VARCHAR(100),
  shipping_street_address VARCHAR(255),
  shipping_city VARCHAR(100),
  shipping_state_province VARCHAR(100),
  shipping_postal_code VARCHAR(20),
  shipping_country VARCHAR(100),
  customer_tier VARCHAR(50) DEFAULT 'standard',
  lifetime_purchase_value NUMERIC(15, 2) DEFAULT 0 CHECK (lifetime_purchase_value >= 0),
  total_orders_count INTEGER DEFAULT 0 CHECK (total_orders_count >= 0),
  is_subscribed_to_newsletter BOOLEAN DEFAULT false,
  last_purchase_date DATE,
  account_status VARCHAR(50) DEFAULT 'active',
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, customer_email_address)
);
CREATE TABLE payment_methods (
  payment_method_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customer_profiles(customer_id),
  payment_method_type VARCHAR(50) NOT NULL,
  payment_method_name VARCHAR(100),
  card_last_four_digits VARCHAR(4),
  card_expiry_month INTEGER,
  card_expiry_year INTEGER,
  cardholder_name VARCHAR(200),
  is_default_method BOOLEAN DEFAULT false,
  is_active BOOLEAN DEFAULT true,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE transaction_records (
  transaction_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customer_profiles(customer_id),
  product_id INTEGER NOT NULL REFERENCES product_inventory(product_id),
  payment_method_id INTEGER REFERENCES payment_methods(payment_method_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  transaction_type VARCHAR(50) NOT NULL,
  transaction_amount NUMERIC(12, 2) NOT NULL CHECK (transaction_amount > 0),
  quantity_transacted INTEGER NOT NULL CHECK (quantity_transacted > 0),
  transaction_status VARCHAR(50) DEFAULT 'pending',
  transaction_reference_number VARCHAR(100) UNIQUE,
  currency_code VARCHAR(3) DEFAULT 'USD',
  settlement_status VARCHAR(50) DEFAULT 'unsettled',
  settlement_date DATE,
  notes_comments TEXT,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  processed_timestamp TIMESTAMP
);
CREATE TABLE user_sessions (
  session_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customer_profiles(customer_id),
  session_token VARCHAR(500) UNIQUE NOT NULL,
  session_ip_address VARCHAR(45),
  session_user_agent TEXT,
  session_start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  session_end_time TIMESTAMP,
  session_duration_seconds INTEGER,
  is_session_active BOOLEAN DEFAULT true,
  last_activity_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  device_type VARCHAR(50),
  browser_name VARCHAR(100)
);
CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  affected_table_name VARCHAR(100) NOT NULL,
  affected_record_id INTEGER,
  action_type VARCHAR(50) NOT NULL,
  action_description TEXT,
  changed_by_user VARCHAR(255),
  old_values_json TEXT,
  new_values_json TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address_origin VARCHAR(45),
  result_status VARCHAR(50) DEFAULT 'success'
);
CREATE INDEX idx_organizations_code ON organizations(organization_code);
CREATE INDEX idx_organizations_active ON organizations(is_active);
CREATE INDEX idx_product_categories_org ON product_categories(organization_id);
CREATE INDEX idx_product_categories_parent ON product_categories(parent_category_id);
CREATE INDEX idx_product_inventory_category ON product_inventory(category_id);
CREATE INDEX idx_product_inventory_org ON product_inventory(organization_id);
CREATE INDEX idx_product_inventory_sku ON product_inventory(product_sku);
CREATE INDEX idx_product_inventory_discontinued ON product_inventory(is_discontinued);
CREATE INDEX idx_product_inventory_stock_level ON product_inventory(quantity_in_stock);
CREATE INDEX idx_customer_profiles_org ON customer_profiles(organization_id);
CREATE INDEX idx_customer_profiles_email ON customer_profiles(customer_email_address);
CREATE INDEX idx_customer_profiles_tier ON customer_profiles(customer_tier);
CREATE INDEX idx_customer_profiles_status ON customer_profiles(account_status);
CREATE INDEX idx_payment_methods_customer ON payment_methods(customer_id);
CREATE INDEX idx_payment_methods_default ON payment_methods(is_default_method);
CREATE INDEX idx_transaction_records_customer ON transaction_records(customer_id);
CREATE INDEX idx_transaction_records_product ON transaction_records(product_id);
CREATE INDEX idx_transaction_records_org ON transaction_records(organization_id);
CREATE INDEX idx_transaction_records_status ON transaction_records(transaction_status);
CREATE INDEX idx_transaction_records_date ON transaction_records(created_timestamp);
CREATE INDEX idx_transaction_records_reference ON transaction_records(transaction_reference_number);
CREATE INDEX idx_user_sessions_customer ON user_sessions(customer_id);
CREATE INDEX idx_user_sessions_active ON user_sessions(is_session_active);
CREATE INDEX idx_user_sessions_start_time ON user_sessions(session_start_time);
CREATE INDEX idx_audit_logs_org ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(affected_table_name);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
GRANT USAGE ON SCHEMA public TO app_admin, app_readonly, app_developer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_developer