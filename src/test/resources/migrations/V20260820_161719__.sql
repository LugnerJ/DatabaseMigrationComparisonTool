DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transaction_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS payment_methods;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_description TEXT,
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  company_name VARCHAR(255),
  registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
  total_purchases NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  is_premium_member BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
  address_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  street_address VARCHAR(255) NOT NULL,
  city VARCHAR(100) NOT NULL,
  state_province VARCHAR(100) NOT NULL,
  postal_code VARCHAR(20) NOT NULL,
  country_code VARCHAR(2) NOT NULL,
  address_type VARCHAR(50) NOT NULL DEFAULT 'billing',
  is_default BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES product_categories(category_id),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  category_id INTEGER NOT NULL REFERENCES product_categories(category_id),
  product_description TEXT,
  unit_price NUMERIC(10, 2) NOT NULL,
  quantity_in_stock INTEGER NOT NULL DEFAULT 0,
  reorder_level INTEGER NOT NULL DEFAULT 10,
  supplier_code VARCHAR(100),
  sku VARCHAR(50) UNIQUE,
  is_available BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_methods (
  payment_method_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  payment_method_type VARCHAR(50) NOT NULL,
  card_holder_name VARCHAR(255),
  masked_card_number VARCHAR(20),
  expiration_date VARCHAR(7),
  billing_address_id INTEGER REFERENCES customer_addresses(address_id),
  is_default BOOLEAN NOT NULL DEFAULT FALSE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES product_inventory(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price_at_purchase NUMERIC(10, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
  line_item_total NUMERIC(12, 2) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transaction_details (
  transaction_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_item_id INTEGER NOT NULL REFERENCES order_items(order_item_id),
  payment_method_id INTEGER NOT NULL REFERENCES payment_methods(payment_method_id),
  transaction_amount NUMERIC(12, 2) NOT NULL,
  transaction_status VARCHAR(50) NOT NULL DEFAULT 'pending',
  transaction_reference_code VARCHAR(100) UNIQUE NOT NULL,
  processing_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  completion_date TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  old_values TEXT,
  new_values TEXT,
  modified_by VARCHAR(255) NOT NULL DEFAULT 'system',
  modification_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_customers_email ON customers(email_address);
CREATE INDEX idx_customer_addresses_customer ON customer_addresses(customer_id);
CREATE INDEX idx_product_inventory_category ON product_inventory(category_id);
CREATE INDEX idx_payment_methods_customer ON payment_methods(customer_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_transaction_details_customer ON transaction_details(customer_id);
CREATE INDEX idx_transaction_details_status ON transaction_details(transaction_status);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(modification_timestamp);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

INSERT INTO departments (department_name, department_description, budget_allocation) VALUES
('Sales', 'Sales and Business Development Department', 500000.00),
('Operations', 'Operations and Logistics Management', 750000.00),
('Human Resources', 'Human Resources and Personnel Management', 300000.00),
('Finance', 'Finance and Accounting Department', 400000.00);

INSERT INTO product_categories (category_name, category_description, is_active) VALUES
('Electronics', 'Electronic Devices and Accessories', TRUE),
('Clothing', 'Apparel and Fashion Items', TRUE),
('Home and Garden', 'Home Improvement and Garden Products', TRUE);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, is_active) VALUES
('John', 'Anderson', 'john.anderson@company.com', '+1-555-0101', 1, '2020-01-15', 75000.00, TRUE),
('Sarah', 'Bennett', 'sarah.bennett@company.com', '+1-555-0102', 2, '2019-06-20', 82000.00, TRUE),
('Michael', 'Chen', 'michael.chen@company.com', '+1-555-0103', 4, '2021-03-10', 95000.00, TRUE);

INSERT INTO customers (first_name, last_name, email_address, phone_number, company_name, registration_date, total_purchases, is_premium_member) VALUES
('Alice', 'Johnson', 'alice.johnson@email.com', '+1-555-1001', 'Tech Solutions Inc', '2023-01-15', 15000.00, TRUE),
('Robert', 'Williams', 'robert.williams@email.com', '+1-555-1002', 'Global Enterprises Ltd', '2023-02-20', 8500.00, FALSE),
('Emma', 'Davis', 'emma.davis@email.com', '+1-555-1003', NULL, '2023-03-05', 3200.00, FALSE);