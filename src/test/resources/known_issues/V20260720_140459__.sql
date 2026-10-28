DROP DATABASE IF EXISTS migration_complex_db;
CREATE DATABASE migration_complex_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS transaction_logs;
DROP TABLE IF EXISTS audit_history;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15, 2) NOT NULL,
  manager_email VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL UNIQUE,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  full_name VARCHAR(255) NOT NULL,
  department_id INTEGER REFERENCES departments(id),
  user_role VARCHAR(50) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  customer_name VARCHAR(255) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  billing_address TEXT NOT NULL,
  shipping_address TEXT NOT NULL,
  country_code VARCHAR(3),
  company_name VARCHAR(255),
  customer_type VARCHAR(50),
  credit_limit NUMERIC(12, 2),
  is_verified BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
  id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES product_categories(id),
  display_order INTEGER,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_orders (
  id SERIAL PRIMARY KEY,
  order_number VARCHAR(50) NOT NULL UNIQUE,
  customer_id INTEGER NOT NULL REFERENCES customers(id),
  order_status VARCHAR(50) NOT NULL,
  total_amount NUMERIC(12, 2) NOT NULL,
  tax_amount NUMERIC(10, 2),
  discount_amount NUMERIC(10, 2),
  shipping_cost NUMERIC(10, 2),
  delivery_date DATE,
  special_instructions TEXT,
  assigned_user_id INTEGER REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_items (
  id SERIAL PRIMARY KEY,
  sku_code VARCHAR(100) NOT NULL UNIQUE,
  product_name VARCHAR(255) NOT NULL,
  category_id INTEGER REFERENCES product_categories(id),
  unit_price NUMERIC(10, 2) NOT NULL,
  quantity_on_hand INTEGER NOT NULL,
  reorder_level INTEGER,
  supplier_name VARCHAR(255),
  warehouse_location VARCHAR(100),
  last_restock_date DATE,
  expiration_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transaction_logs (
  id SERIAL PRIMARY KEY,
  transaction_id VARCHAR(100) NOT NULL UNIQUE,
  order_id INTEGER REFERENCES customer_orders(id),
  inventory_item_id INTEGER REFERENCES inventory_items(id),
  transaction_type VARCHAR(50) NOT NULL,
  quantity_transacted INTEGER NOT NULL,
  unit_cost NUMERIC(10, 2) NOT NULL,
  total_transaction_value NUMERIC(12, 2) NOT NULL,
  performed_by_user_id INTEGER REFERENCES users(id),
  transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_history (
  id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  performed_by_user_id INTEGER REFERENCES users(id),
  old_values TEXT,
  new_values TEXT,
  change_description TEXT,
  action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_email ON users(email_address);
CREATE INDEX idx_customers_email ON customers(email_address);
CREATE INDEX idx_orders_customer_id ON customer_orders(customer_id);
CREATE INDEX idx_orders_status ON customer_orders(order_status);
CREATE INDEX idx_orders_date ON customer_orders(created_at);
CREATE INDEX idx_inventory_category ON inventory_items(category_id);
CREATE INDEX idx_inventory_sku ON inventory_items(sku_code);
CREATE INDEX idx_transactions_order_id ON transaction_logs(order_id);
CREATE INDEX idx_transactions_date ON transaction_logs(transaction_date);
CREATE INDEX idx_audit_table_record ON audit_history(table_name, record_id);

GRANT CONNECT ON DATABASE migration_complex_db TO app_admin, app_user, app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments, users, customers, product_categories, customer_orders, inventory_items, transaction_logs, audit_history TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments, customers, product_categories, customer_orders, inventory_items TO app_readonly;

GRANT app_admin TO app_user;
GRANT app_readonly TO app_user;