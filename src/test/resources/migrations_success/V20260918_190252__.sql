DROP TABLE IF EXISTS operational.user_sessions;
DROP TABLE IF EXISTS operational.transaction_details;
DROP TABLE IF EXISTS operational.product_inventory;
DROP TABLE IF EXISTS operational.customer_accounts;
DROP TABLE IF EXISTS operational.departments;
DROP TABLE IF EXISTS operational.employees;
DROP TABLE IF EXISTS analytics.audit_logs;
DROP SCHEMA IF EXISTS analytics;
DROP SCHEMA IF EXISTS operational;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_operator;
DROP USER IF EXISTS report_viewer;

CREATE SCHEMA operational;
CREATE SCHEMA analytics;

CREATE TABLE operational.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE operational.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  manager_id INTEGER REFERENCES operational.employees(employee_id),
  budget NUMERIC(12, 2) CHECK (budget >= 0),
  established_date DATE NOT NULL,
  description TEXT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE operational.customer_accounts (
  account_id BIGSERIAL PRIMARY KEY,
  customer_name VARCHAR(200) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  account_type VARCHAR(50) CHECK (account_type IN ('PERSONAL', 'BUSINESS', 'PREMIUM')),
  credit_limit NUMERIC(15, 2) NOT NULL DEFAULT 5000.00 CHECK (credit_limit > 0),
  account_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (account_status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'CLOSED')),
  registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_activity TIMESTAMP,
  country VARCHAR(100),
  postal_code VARCHAR(20)
);

CREATE TABLE operational.product_inventory (
  product_id BIGSERIAL PRIMARY KEY,
  product_name VARCHAR(300) NOT NULL,
  sku VARCHAR(100) UNIQUE NOT NULL,
  category VARCHAR(100) NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0),
  quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
  reorder_level INTEGER DEFAULT 10 CHECK (reorder_level >= 0),
  last_restocked TIMESTAMP,
  supplier_id INTEGER,
  warehouse_location VARCHAR(100),
  expiration_date DATE,
  is_discontinued BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE operational.transaction_details (
  transaction_id BIGSERIAL PRIMARY KEY,
  account_id BIGINT NOT NULL REFERENCES operational.customer_accounts(account_id) ON DELETE RESTRICT,
  product_id BIGINT REFERENCES operational.product_inventory(product_id) ON DELETE RESTRICT,
  employee_id INTEGER REFERENCES operational.employees(employee_id),
  transaction_type VARCHAR(50) NOT NULL CHECK (transaction_type IN ('PURCHASE', 'RETURN', 'EXCHANGE', 'REFUND', 'CREDIT')),
  transaction_amount NUMERIC(12, 2) NOT NULL CHECK (transaction_amount > 0),
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  payment_method VARCHAR(50) CHECK (payment_method IN ('CASH', 'CREDIT_CARD', 'DEBIT_CARD', 'BANK_TRANSFER', 'DIGITAL_WALLET')),
  reference_number VARCHAR(100) UNIQUE,
  notes TEXT,
  is_reconciled BOOLEAN DEFAULT false,
  reconciliation_date TIMESTAMP
);

CREATE TABLE operational.user_sessions (
  session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  account_id BIGINT NOT NULL REFERENCES operational.customer_accounts(account_id) ON DELETE RESTRICT,
  session_token VARCHAR(500) NOT NULL UNIQUE,
  login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  logout_timestamp TIMESTAMP,
  ip_address VARCHAR(50),
  user_agent TEXT,
  is_active BOOLEAN DEFAULT true,
  last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE analytics.audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(150) NOT NULL,
  operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE')),
  record_id BIGINT,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(150),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address_source VARCHAR(50),
  application_name VARCHAR(100),
  transaction_id BIGINT
);

CREATE INDEX idx_employees_email ON operational.employees(email);
CREATE INDEX idx_employees_hire_date ON operational.employees(hire_date);
CREATE INDEX idx_departments_manager_id ON operational.departments(manager_id);
CREATE INDEX idx_customer_accounts_email ON operational.customer_accounts(email);
CREATE INDEX idx_customer_accounts_status ON operational.customer_accounts(account_status);
CREATE INDEX idx_product_inventory_category ON operational.product_inventory(category);
CREATE INDEX idx_product_inventory_sku ON operational.product_inventory(sku);
CREATE INDEX idx_transaction_details_account_id ON operational.transaction_details(account_id);
CREATE INDEX idx_transaction_details_transaction_date ON operational.transaction_details(transaction_date);
CREATE INDEX idx_transaction_details_employee_id ON operational.transaction_details(employee_id);
CREATE INDEX idx_user_sessions_account_id ON operational.user_sessions(account_id);
CREATE INDEX idx_user_sessions_login_timestamp ON operational.user_sessions(login_timestamp);
CREATE INDEX idx_audit_logs_operation_type ON analytics.audit_logs(operation_type);
CREATE INDEX idx_audit_logs_timestamp ON analytics.audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_table_name ON analytics.audit_logs(table_name);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_operator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA operational TO migration_admin;
GRANT USAGE ON SCHEMA analytics TO migration_admin;
GRANT USAGE ON SCHEMA operational TO data_operator;
GRANT USAGE ON SCHEMA analytics TO data_operator;
GRANT USAGE ON SCHEMA operational TO report_viewer;
GRANT USAGE ON SCHEMA analytics TO report_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA operational TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA operational TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA analytics TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA operational TO data_operator;
GRANT SELECT, INSERT, UPDATE ON operational.transaction_details TO data_operator;
GRANT SELECT, INSERT, UPDATE ON operational.user_sessions TO data_operator;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA operational TO data_operator;

GRANT SELECT ON ALL TABLES IN SCHEMA operational TO report_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO report_viewer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA operational TO report_viewer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA analytics TO report_viewer;

INSERT INTO operational.employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Smith', 'john.smith@company.com', '2020-01-15', 65000.00);
INSERT INTO operational.employees (first_name, last_name, email, hire_date, salary) VALUES ('Sarah', 'Johnson', 'sarah.johnson@company.com', '2021-03-20', 72000.00);
INSERT INTO operational.employees (first_name, last_name, email, hire_date, salary) VALUES ('Michael', 'Williams', 'michael.williams@company.com', '2019-06-10', 85000.00);

INSERT INTO operational.departments (department_name, manager_id, budget, established_date, description) VALUES ('Sales', 1, 250000.00, '2015-01-01', 'Responsible for all sales activities and customer acquisition');
INSERT INTO operational.departments (department_name, manager_id, budget, established_date, description) VALUES ('Operations', 2, 180000.00, '2016-05-15', 'Handles daily operational tasks and inventory management');
INSERT INTO operational.departments (department_name, manager_id, budget, established_date, description) VALUES ('Finance', 3, 200000.00, '2014-11-01', 'Manages financial planning and accounting operations');

INSERT INTO operational.customer_accounts (customer_name, email, phone_number, account_type, credit_limit, account_status, country, postal_code) VALUES ('Acme Corporation', 'contact@acme.com', '+1-555-0100', 'BUSINESS', 50000.00, 'ACTIVE', 'United States', '10001');
INSERT INTO operational.customer_accounts (customer_name, email, phone_number, account_type, credit_limit, account_status, country, postal_code) VALUES ('Jane Doe', 'jane.doe@email.com', '+1-555-0101', 'PERSONAL', 10000.00, 'ACTIVE', 'United States', '10002');
INSERT INTO operational.customer_accounts (customer_name, email, phone_number, account_type, credit_limit, account_status, country, postal_code) VALUES ('Global Enterprises Inc', 'admin@globalenterprises.com', '+1-555-0102', 'PREMIUM', 100000.00, 'ACTIVE', 'Canada', 'M5V3A8');

INSERT INTO operational.product_inventory (product_name, sku, category, unit_price, quantity_on_hand, reorder_level, warehouse_location) VALUES ('Laptop Computer', 'LPT-001-BLK', 'Electronics', 1299.99, 45, 10, 'Warehouse A - Shelf 5');
INSERT INTO operational.product_inventory (product_name, sku, category, unit_price, quantity_on_hand, reorder_level, warehouse_location) VALUES ('Wireless Mouse', 'MSE-002-SLV', 'Electronics', 29.99, 250, 50, 'Warehouse B - Shelf 2');
INSERT INTO operational.product_inventory (product_name, sku, category, unit_price, quantity_on_hand, reorder_level, warehouse_location) VALUES ('USB-C Cable Pack', 'CBL-003-WHT', 'Accessories', 15.99, 180, 40, 'Warehouse A - Shelf 8');

INSERT INTO operational.transaction_details (account_id, product_id, employee_id, transaction_type, transaction_amount, quantity, payment_method, reference_number) VALUES (1, 1, 1, 'PURCHASE', 1299.99, 1, 'BANK_TRANSFER', 'REF-2024-001');
INSERT INTO operational.transaction_details (account_id, product_id, employee_id, transaction_type, transaction_amount, quantity, payment_method, reference_number) VALUES (2, 2, 2, 'PURCHASE', 59.98, 2, 'CREDIT_CARD', 'REF-2024-002');
INSERT INTO operational.transaction_details (account_id, product_id, employee_id, transaction_type, transaction_amount, quantity, payment_method, reference_number) VALUES (3, 3, 1, 'PURCHASE', 47.97, 3, 'DEBIT_CARD', 'REF-2024-003');

COMMENT ON TABLE operational.employees IS 'Stores employee information including personal details and compensation';
COMMENT ON TABLE operational.departments IS 'Contains department information with budget allocation and management';
COMMENT ON TABLE operational.customer_accounts IS 'Maintains customer account records with account types and status tracking';
COMMENT ON TABLE operational.product_inventory IS 'Tracks product inventory levels and warehouse locations';
COMMENT ON TABLE operational.transaction_details IS 'Records all transaction activities with reconciliation status';
COMMENT ON TABLE operational.user_sessions IS 'Manages user session information for security and access tracking';
COMMENT ON TABLE analytics.audit_logs IS 'Comprehensive audit trail of all database modifications';

COMMENT ON COLUMN operational.employees.salary IS 'Monthly salary in USD, must be greater than zero';
COMMENT ON COLUMN operational.customer_accounts.credit_limit IS 'Maximum credit available to the customer account';
COMMENT ON COLUMN operational.product_inventory.quantity_on_hand IS 'Current available quantity of product in stock';
COMMENT ON COLUMN operational.transaction_details.is_reconciled IS 'Indicates whether the transaction has been verified against source records';
COMMENT ON COLUMN analytics.audit_logs.operation_type IS 'Type of database operation: INSERT, UPDATE, DELETE, or TRUNCATE';