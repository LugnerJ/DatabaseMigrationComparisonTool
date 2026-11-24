DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON DATABASE complex_migration_db TO app_admin;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transaction_details;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_description TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT true NOT NULL
);
CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15,2) NOT NULL CHECK (budget_allocation > 0),
  manager_email VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT true NOT NULL
);
CREATE TABLE user_profiles (
  user_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  user_role VARCHAR(50) NOT NULL CHECK (user_role IN ('ADMIN', 'MANAGER', 'EMPLOYEE', 'VIEWER')),
  hire_date DATE NOT NULL,
  salary NUMERIC(12,2) CHECK (salary > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT true NOT NULL
);
CREATE TABLE product_inventory (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  category VARCHAR(100) NOT NULL,
  stock_quantity INTEGER NOT NULL CHECK (stock_quantity >= 0),
  reorder_level INTEGER NOT NULL CHECK (reorder_level >= 0),
  unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price > 0),
  supplier_id INTEGER,
  warehouse_location VARCHAR(100),
  last_restock_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_available BOOLEAN DEFAULT true NOT NULL
);
CREATE TABLE transaction_details (
  transaction_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES user_profiles(user_id),
  product_id INTEGER NOT NULL REFERENCES product_inventory(product_id),
  transaction_type VARCHAR(50) NOT NULL CHECK (transaction_type IN ('PURCHASE', 'RETURN', 'ADJUSTMENT', 'RESTOCK')),
  quantity_changed INTEGER NOT NULL,
  transaction_amount NUMERIC(12,2) NOT NULL,
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  reference_number VARCHAR(100),
  notes TEXT,
  status VARCHAR(50) DEFAULT 'PENDING' NOT NULL CHECK (status IN ('PENDING', 'COMPLETED', 'CANCELLED', 'FAILED')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);
CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER NOT NULL,
  user_id INTEGER REFERENCES user_profiles(user_id),
  old_values TEXT,
  new_values TEXT,
  change_reason VARCHAR(255),
  audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  ip_address VARCHAR(50),
  session_id VARCHAR(100)
);
CREATE INDEX idx_organizations_name ON organizations(organization_name);
CREATE INDEX idx_departments_org_id ON departments(organization_id);
CREATE INDEX idx_departments_code ON departments(department_code);
CREATE INDEX idx_user_profiles_dept_id ON user_profiles(department_id);
CREATE INDEX idx_user_profiles_email ON user_profiles(email_address);
CREATE INDEX idx_user_profiles_role ON user_profiles(user_role);
CREATE INDEX idx_product_inventory_category ON product_inventory(category);
CREATE INDEX idx_product_inventory_name ON product_inventory(product_name);
CREATE INDEX idx_transaction_details_user_id ON transaction_details(user_id);
CREATE INDEX idx_transaction_details_product_id ON transaction_details(product_id);
CREATE INDEX idx_transaction_details_date ON transaction_details(transaction_date);
CREATE INDEX idx_transaction_details_type ON transaction_details(transaction_type);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(audit_timestamp);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON organizations, departments, user_profiles, product_inventory, transaction_details TO app_user;
GRANT SELECT ON organizations, departments, user_profiles, product_inventory, transaction_details, audit_logs TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_user;
INSERT INTO organizations (organization_name, organization_description) VALUES ('TechCorp International', 'A leading technology services provider with global operations');
INSERT INTO organizations (organization_name, organization_description) VALUES ('GreenEnergy Solutions', 'Renewable energy and sustainable technology solutions');
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation, manager_email) VALUES (1, 'Software Development', 'SD-001', 500000.00, 'sd.manager@techcorp.com');
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation, manager_email) VALUES (1, 'Quality Assurance', 'QA-001', 250000.00, 'qa.manager@techcorp.com');
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation, manager_email) VALUES (2, 'Solar Panel Manufacturing', 'SPM-001', 750000.00, 'spm.manager@greenenergy.com');
INSERT INTO user_profiles (department_id, first_name, last_name, email_address, phone_number, user_role, hire_date, salary) VALUES (1, 'John', 'Anderson', 'john.anderson@techcorp.com', '+1-555-0101', 'ADMIN', '2020-01-15', 120000.00);
INSERT INTO user_profiles (department_id, first_name, last_name, email_address, phone_number, user_role, hire_date, salary) VALUES (1, 'Sarah', 'Martinez', 'sarah.martinez@techcorp.com', '+1-555-0102', 'MANAGER', '2019-06-20', 95000.00);
INSERT INTO user_profiles (department_id, first_name, last_name, email_address, phone_number, user_role, hire_date, salary) VALUES (2, 'Michael', 'Thompson', 'michael.thompson@techcorp.com', '+1-555-0103', 'EMPLOYEE', '2021-03-10', 75000.00);
INSERT INTO user_profiles (department_id, first_name, last_name, email_address, phone_number, user_role, hire_date, salary) VALUES (3, 'Jennifer', 'Wilson', 'jennifer.wilson@greenenergy.com', '+1-555-0104', 'MANAGER', '2018-11-05', 98000.00);
INSERT INTO product_inventory (product_name, product_description, category, stock_quantity, reorder_level, unit_price, warehouse_location, last_restock_date) VALUES ('High-Efficiency Solar Panel', 'Premium monocrystalline solar panel with 22 percent efficiency', 'Solar Equipment', 500, 50, 350.00, 'WH-A-01', CURRENT_DATE);
INSERT INTO product_inventory (product_name, product_description, category, stock_quantity, reorder_level, unit_price, warehouse_location, last_restock_date) VALUES ('Lithium Battery Pack', 'Industrial-grade lithium-ion battery storage system', 'Energy Storage', 200, 30, 2500.00, 'WH-B-02', CURRENT_DATE - INTERVAL '10 days');
INSERT INTO product_inventory (product_name, product_description, category, stock_quantity, reorder_level, unit_price, warehouse_location, last_restock_date) VALUES ('Power Inverter Pro', 'Three-phase power inverter for commercial installations', 'Power Systems', 150, 20, 1200.00, 'WH-C-03', CURRENT_DATE - INTERVAL '5 days');
INSERT INTO product_inventory (product_name, product_description, category, stock_quantity, reorder_level, unit_price, warehouse_location, last_restock_date) VALUES ('Mounting Hardware Kit', 'Complete stainless steel mounting hardware and brackets', 'Installation', 1000, 100, 45.00, 'WH-D-04', CURRENT_DATE - INTERVAL '15 days');
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;