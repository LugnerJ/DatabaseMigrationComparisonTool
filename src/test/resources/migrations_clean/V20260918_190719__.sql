DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employee_details CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
  detail_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL UNIQUE REFERENCES employees(employee_id) ON DELETE RESTRICT,
  birth_date DATE,
  social_security_number VARCHAR(11),
  address VARCHAR(500),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  emergency_contact_name VARCHAR(200),
  emergency_contact_phone VARCHAR(20),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_current BOOLEAN NOT NULL DEFAULT TRUE,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_assignments(role_id) ON DELETE RESTRICT,
  permission_type VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  can_create BOOLEAN NOT NULL DEFAULT FALSE,
  can_read BOOLEAN NOT NULL DEFAULT FALSE,
  can_update BOOLEAN NOT NULL DEFAULT FALSE,
  can_delete BOOLEAN NOT NULL DEFAULT FALSE,
  is_granted BOOLEAN NOT NULL DEFAULT TRUE,
  granted_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  action_type VARCHAR(50) NOT NULL,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_session_id VARCHAR(500)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employee_details_employee_id ON employee_details(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_current ON role_assignments(is_current);
CREATE INDEX idx_user_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_record_id ON audit_logs(record_id);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_readwrite;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON employee_details TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON employee_details TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_readwrite;
GRANT SELECT ON audit_logs TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO app_admin;

INSERT INTO departments (department_name, description, budget_allocation) VALUES 
  ('Human Resources', 'Human Resources and Personnel Management', 250000.00),
  ('Information Technology', 'IT Infrastructure and Development', 500000.00),
  ('Finance', 'Financial Operations and Accounting', 300000.00),
  ('Sales', 'Sales and Business Development', 400000.00),
  ('Operations', 'Business Operations and Administration', 350000.00);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary) VALUES
  ('Alice', 'Johnson', 'alice.johnson@company.com', '555-0101', 1, '2020-01-15', 85000.00),
  ('Robert', 'Smith', 'robert.smith@company.com', '555-0102', 2, '2019-06-20', 95000.00),
  ('Emma', 'Williams', 'emma.williams@company.com', '555-0103', 3, '2021-03-10', 75000.00),
  ('Michael', 'Brown', 'michael.brown@company.com', '555-0104', 4, '2020-09-05', 80000.00),
  ('Sarah', 'Davis', 'sarah.davis@company.com', '555-0105', 5, '2018-11-12', 82000.00);

INSERT INTO employee_details (employee_id, birth_date, address, city, postal_code, country) VALUES
  (1, '1990-05-20', '123 Oak Street', 'Springfield', '62701', 'USA'),
  (2, '1985-08-15', '456 Elm Avenue', 'Chicago', '60601', 'USA'),
  (3, '1992-12-03', '789 Maple Road', 'New York', '10001', 'USA'),
  (4, '1988-03-27', '321 Pine Lane', 'Los Angeles', '90001', 'USA'),
  (5, '1991-07-14', '654 Cedar Drive', 'Houston', '77001', 'USA');

INSERT INTO role_assignments (employee_id, role_name, role_description, is_current) VALUES
  (1, 'HR Manager', 'Manages human resources operations', TRUE),
  (2, 'IT Director', 'Directs IT operations and strategy', TRUE),
  (3, 'Finance Manager', 'Manages financial operations', TRUE),
  (4, 'Sales Director', 'Directs sales operations', TRUE),
  (5, 'Operations Manager', 'Manages daily operations', TRUE);

INSERT INTO user_permissions (role_id, permission_type, resource_name, can_create, can_read, can_update, can_delete) VALUES
  (1, 'EMPLOYEE_MANAGEMENT', 'employees', TRUE, TRUE, TRUE, FALSE),
  (1, 'DEPARTMENT_MANAGEMENT', 'departments', FALSE, TRUE, TRUE, FALSE),
  (2, 'SYSTEM_ADMINISTRATION', 'system_config', TRUE, TRUE, TRUE, TRUE),
  (3, 'FINANCIAL_OPERATIONS', 'payroll', TRUE, TRUE, TRUE, FALSE),
  (4, 'SALES_MANAGEMENT', 'sales_data', TRUE, TRUE, TRUE, FALSE),
  (5, 'OPERATIONS_MANAGEMENT', 'operations', TRUE, TRUE, TRUE, FALSE);