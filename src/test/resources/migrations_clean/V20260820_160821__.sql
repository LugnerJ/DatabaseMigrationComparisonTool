DROP DATABASE IF EXISTS migration_complex_db;
CREATE DATABASE migration_complex_db;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_viewer;
DROP USER IF EXISTS migration_editor;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS resource_allocations;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_info;

CREATE TABLE company_info (
  company_id BIGSERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  registration_number VARCHAR(100) NOT NULL UNIQUE,
  established_date DATE NOT NULL,
  headquarters_address TEXT NOT NULL,
  contact_email VARCHAR(255) NOT NULL,
  contact_phone VARCHAR(20) NOT NULL,
  total_employees INTEGER NOT NULL,
  annual_revenue NUMERIC(15, 2) NOT NULL,
  industry_sector VARCHAR(100) NOT NULL,
  website_url VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  company_id BIGINT NOT NULL REFERENCES company_info(company_id),
  department_name VARCHAR(150) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  department_description TEXT,
  budget_allocation NUMERIC(12, 2) NOT NULL,
  manager_id BIGINT,
  floor_number INTEGER NOT NULL,
  department_phone VARCHAR(20),
  department_email VARCHAR(255),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(company_id, department_code)
);

CREATE TABLE employees (
  employee_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  company_id BIGINT NOT NULL REFERENCES company_info(company_id),
  first_name VARCHAR(100) NOT NULL,
  middle_name VARCHAR(100),
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE NOT NULL,
  employee_code VARCHAR(50) NOT NULL UNIQUE,
  job_title VARCHAR(150) NOT NULL,
  employment_type VARCHAR(50) NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  hire_date DATE NOT NULL,
  termination_date DATE,
  supervisor_id BIGINT REFERENCES employees(employee_id),
  office_location VARCHAR(100),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_role VARCHAR(150) NOT NULL,
  assignment_type VARCHAR(100) NOT NULL,
  percentage_allocation NUMERIC(5, 2) NOT NULL,
  is_primary BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  budget_year INTEGER NOT NULL,
  total_budget NUMERIC(15, 2) NOT NULL,
  personnel_budget NUMERIC(15, 2) NOT NULL,
  operations_budget NUMERIC(15, 2) NOT NULL,
  capital_budget NUMERIC(15, 2) NOT NULL,
  contingency_budget NUMERIC(15, 2) NOT NULL,
  budget_status VARCHAR(50) NOT NULL,
  approval_date DATE,
  approved_by BIGINT REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, budget_year)
);

CREATE TABLE resource_allocations (
  allocation_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  employee_id BIGINT REFERENCES employees(employee_id),
  resource_type VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  resource_description TEXT,
  quantity INTEGER NOT NULL,
  unit_cost NUMERIC(12, 2) NOT NULL,
  total_cost NUMERIC(15, 2) NOT NULL,
  allocation_date DATE NOT NULL,
  expiration_date DATE,
  allocation_status VARCHAR(50) NOT NULL,
  priority_level VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  permission_type VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  resource_id BIGINT,
  can_read BOOLEAN DEFAULT FALSE,
  can_write BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  granted_by VARCHAR(100),
  grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_name, permission_type, resource_type, resource_id)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id BIGINT,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50) NOT NULL,
  error_message TEXT
);

CREATE INDEX idx_company_name ON company_info(company_name);
CREATE INDEX idx_employee_email ON employees(email_address);
CREATE INDEX idx_employee_code ON employees(employee_code);
CREATE INDEX idx_department_company ON departments(company_id);
CREATE INDEX idx_employee_department ON employees(department_id);
CREATE INDEX idx_assignment_employee ON employee_assignments(employee_id);
CREATE INDEX idx_budget_department ON department_budgets(department_id);
CREATE INDEX idx_resource_department ON resource_allocations(department_id);
CREATE INDEX idx_permission_user ON user_permissions(user_name);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);

GRANT CONNECT ON DATABASE migration_complex_db TO migration_admin;
GRANT CONNECT ON DATABASE migration_complex_db TO migration_viewer;
GRANT CONNECT ON DATABASE migration_complex_db TO migration_editor;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_viewer;
GRANT USAGE ON SCHEMA public TO migration_editor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_viewer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_viewer;

GRANT SELECT, INSERT, UPDATE ON company_info TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON resource_allocations TO migration_editor;
GRANT SELECT ON user_permissions TO migration_editor;
GRANT SELECT ON audit_logs TO migration_editor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_editor;

INSERT INTO company_info (company_name, registration_number, established_date, headquarters_address, contact_email, contact_phone, total_employees, annual_revenue, industry_sector, website_url) VALUES ('TechCorp Industries', 'REG-2024-001', '2010-05-15', '123 Innovation Drive, Tech City, TC 12345', 'info@techcorp.com', '+1-555-0100', 500, 50000000.00, 'Technology', 'https://www.techcorp.com');

INSERT INTO departments (company_id, department_name, department_code, department_description, budget_allocation, floor_number, department_phone, department_email, is_active) VALUES (1, 'Engineering', 'ENG', 'Software and Infrastructure Engineering', 5000000.00, 3, '+1-555-0101', 'eng@techcorp.com', TRUE);

INSERT INTO departments (company_id, department_name, department_code, department_description, budget_allocation, floor_number, department_phone, department_email, is_active) VALUES (1, 'Human Resources', 'HR', 'Personnel Management and Development', 1000000.00, 1, '+1-555-0102', 'hr@techcorp.com', TRUE);

INSERT INTO employees (department_id, company_id, first_name, middle_name, last_name, email_address, phone_number, date_of_birth, employee_code, job_title, employment_type, salary, hire_date, is_active) VALUES (1, 1, 'John', 'Michael', 'Smith', 'john.smith@techcorp.com', '+1-555-0200', '1985-03-20', 'EMP-001', 'Senior Software Engineer', 'Full-Time', 120000.00, '2015-06-10', TRUE);

INSERT INTO employees (department_id, company_id, first_name, middle_name, last_name, email_address, phone_number, date_of_birth, employee_code, job_title, employment_type, salary, hire_date, is_active) VALUES (2, 1, 'Sarah', 'Elizabeth', 'Johnson', 'sarah.johnson@techcorp.com', '+1-555-0201', '1988-07-15', 'EMP-002', 'HR Manager', 'Full-Time', 90000.00, '2018-01-08', TRUE);

INSERT INTO user_permissions (user_name, permission_type, resource_type, resource_id, can_read, can_write, can_delete, can_execute, granted_by, is_active) VALUES ('migration_admin', 'ADMINISTRATIVE', 'ALL_RESOURCES', NULL, TRUE, TRUE, TRUE, TRUE, 'SYSTEM', TRUE);

INSERT INTO user_permissions (user_name, permission_type, resource_type, resource_id, can_read, can_write, can_delete, can_execute, granted_by, is_active) VALUES ('migration_viewer', 'VIEW_ONLY', 'EMPLOYEES', NULL, TRUE, FALSE, FALSE, FALSE, 'SYSTEM', TRUE);

INSERT INTO user_permissions (user_name, permission_type, resource_type, resource_id, can_read, can_write, can_delete, can_execute, granted_by, is_active) VALUES ('migration_editor', 'EDIT', 'EMPLOYEES', NULL, TRUE, TRUE, FALSE, FALSE, 'SYSTEM', TRUE);