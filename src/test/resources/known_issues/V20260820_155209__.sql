DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS data_analyst;
DROP ROLE IF EXISTS admin_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  customer_name VARCHAR(255) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  address_line_1 VARCHAR(255) NOT NULL,
  address_line_2 VARCHAR(255),
  city VARCHAR(100) NOT NULL,
  postal_code VARCHAR(20) NOT NULL,
  country VARCHAR(100) NOT NULL,
  date_of_birth DATE,
  customer_status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by VARCHAR(100),
  updated_by VARCHAR(100)
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  category VARCHAR(100) NOT NULL,
  unit_price DECIMAL(12, 2) NOT NULL,
  supplier_name VARCHAR(255),
  stock_quantity INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  product_status VARCHAR(50) DEFAULT 'active',
  creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modification_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  sku VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expected_delivery_date DATE,
  actual_delivery_date DATE,
  order_total DECIMAL(14, 2),
  order_status VARCHAR(50) DEFAULT 'pending',
  payment_method VARCHAR(100),
  shipping_address_line_1 VARCHAR(255),
  shipping_address_line_2 VARCHAR(255),
  shipping_city VARCHAR(100),
  shipping_postal_code VARCHAR(20),
  shipping_country VARCHAR(100),
  notes TEXT,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price_at_purchase DECIMAL(12, 2) NOT NULL,
  discount_percentage DECIMAL(5, 2) DEFAULT 0.00,
  tax_amount DECIMAL(12, 2) DEFAULT 0.00,
  line_item_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE inventory (
  inventory_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  warehouse_location VARCHAR(100),
  quantity_on_hand INTEGER NOT NULL DEFAULT 0,
  quantity_reserved INTEGER NOT NULL DEFAULT 0,
  last_counted_date DATE,
  recount_required BOOLEAN DEFAULT FALSE,
  inventory_status VARCHAR(50) DEFAULT 'in_stock'
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  manager_name VARCHAR(255),
  budget_allocation DECIMAL(14, 2),
  establishment_date DATE DEFAULT CURRENT_DATE,
  department_description TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  parent_department_id INTEGER REFERENCES departments(department_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  job_title VARCHAR(100),
  salary_amount DECIMAL(12, 2),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  manager_id INTEGER REFERENCES employees(employee_id),
  employee_status VARCHAR(50) DEFAULT 'active',
  date_of_birth DATE,
  ssn_number VARCHAR(20) UNIQUE,
  emergency_contact_name VARCHAR(255),
  emergency_contact_phone VARCHAR(20),
  employment_type VARCHAR(50),
  last_review_date DATE,
  next_review_date DATE,
  record_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  record_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transactions (
  transaction_id SERIAL PRIMARY KEY,
  order_id INTEGER REFERENCES orders(order_id),
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  transaction_amount DECIMAL(14, 2) NOT NULL,
  transaction_type VARCHAR(50) NOT NULL,
  payment_method_used VARCHAR(100),
  transaction_reference_number VARCHAR(100) UNIQUE,
  transaction_status VARCHAR(50) DEFAULT 'completed',
  processor_response_code VARCHAR(50),
  merchant_reference VARCHAR(100),
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  processed_by VARCHAR(100),
  notes_and_comments TEXT,
  reconciliation_status VARCHAR(50) DEFAULT 'pending',
  reconciliation_date DATE
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER,
  changed_by_user VARCHAR(100),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  affected_rows_count INTEGER DEFAULT 1,
  change_description TEXT,
  approval_status VARCHAR(50) DEFAULT 'pending',
  approved_by VARCHAR(100),
  approval_date TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_role VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  select_permission BOOLEAN DEFAULT FALSE,
  insert_permission BOOLEAN DEFAULT FALSE,
  update_permission BOOLEAN DEFAULT FALSE,
  delete_permission BOOLEAN DEFAULT FALSE,
  created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO data_analyst;
GRANT CONNECT ON DATABASE complex_migration_db TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, UPDATE ON inventory TO app_user;

GRANT SELECT ON products TO app_user;
GRANT SELECT ON inventory TO app_user;

GRANT SELECT, INSERT, UPDATE ON transactions TO app_user;

GRANT SELECT ON customers TO data_analyst;
GRANT SELECT ON orders TO data_analyst;
GRANT SELECT ON order_items TO data_analyst;
GRANT SELECT ON products TO data_analyst;
GRANT SELECT ON inventory TO data_analyst;
GRANT SELECT ON transactions TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

CREATE INDEX idx_customers_email ON customers(email_address);
CREATE INDEX idx_customers_status ON customers(customer_status);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_status ON products(product_status);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_inventory_status ON inventory(inventory_status);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_status ON employees(employee_status);
CREATE INDEX idx_transactions_customer_id ON transactions(customer_id);
CREATE INDEX idx_transactions_date ON transactions(transaction_date);
CREATE INDEX idx_transactions_status ON transactions(transaction_status);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

INSERT INTO departments (department_name, department_code, manager_name, budget_allocation, department_description) 
VALUES 
  ('Sales and Marketing', 'SALES', 'John Mitchell', 500000.00, 'Department responsible for sales operations and marketing initiatives'),
  ('Operations and Logistics', 'OPS', 'Sarah Johnson', 750000.00, 'Department managing supply chain and operational excellence'),
  ('Human Resources', 'HR', 'Michael Rodriguez', 300000.00, 'Department handling employee management and recruitment'),
  ('Information Technology', 'IT', 'Emily Chen', 600000.00, 'Department providing technology infrastructure and support'),
  ('Finance and Accounting', 'FIN', 'David Thompson', 400000.00, 'Department managing financial operations and reporting');

INSERT INTO user_permissions (user_role, table_name, select_permission, insert_permission, update_permission, delete_permission)
VALUES
  ('app_user', 'customers', TRUE, TRUE, TRUE, FALSE),
  ('app_user', 'orders', TRUE, TRUE, TRUE, FALSE),
  ('app_user', 'order_items', TRUE, TRUE, TRUE, FALSE),
  ('app_user', 'products', TRUE, FALSE, FALSE, FALSE),
  ('app_user', 'inventory', TRUE, FALSE, TRUE, FALSE),
  ('app_user', 'transactions', TRUE, TRUE, TRUE, FALSE),
  ('data_analyst', 'customers', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'orders', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'order_items', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'products', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'inventory', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'transactions', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'departments', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'employees', TRUE, FALSE, FALSE, FALSE),
  ('data_analyst', 'audit_logs', TRUE, FALSE, FALSE, FALSE),
  ('admin_user', 'customers', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'orders', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'order_items', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'products', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'inventory', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'transactions', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'departments', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'employees', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'audit_logs', TRUE, TRUE, TRUE, TRUE),
  ('admin_user', 'user_permissions', TRUE, TRUE, TRUE, TRUE);