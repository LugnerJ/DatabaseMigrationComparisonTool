DROP TABLE IF EXISTS user_activity_logs CASCADE;
DROP TABLE IF EXISTS permission_assignments CASCADE;
DROP TABLE IF EXISTS resource_metadata CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS users_system CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(128) UNIQUE NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) UNIQUE NOT NULL,
  department_code VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  manager_id INTEGER REFERENCES users_system(user_id),
  budget_year INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) UNIQUE NOT NULL,
  role_code VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  permission_level INTEGER CHECK (permission_level BETWEEN 1 AND 100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(15, 2) NOT NULL,
  spent_amount NUMERIC(15, 2) DEFAULT 0.00,
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_amount - spent_amount) STORED,
  budget_status VARCHAR(50),
  last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_metadata (
  resource_id SERIAL PRIMARY KEY,
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  owner_user_id INTEGER REFERENCES users_system(user_id),
  department_id INTEGER REFERENCES departments(department_id),
  classification_level VARCHAR(50),
  creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  modification_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  resource_size BIGINT,
  is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE permission_assignments (
  assignment_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users_system(user_id),
  role_id INTEGER NOT NULL REFERENCES employee_roles(role_id),
  resource_id INTEGER REFERENCES resource_metadata(resource_id),
  department_id INTEGER REFERENCES departments(department_id),
  assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(user_id, role_id, resource_id)
);

CREATE TABLE user_activity_logs (
  activity_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users_system(user_id),
  activity_type VARCHAR(100) NOT NULL,
  activity_description TEXT,
  resource_id INTEGER REFERENCES resource_metadata(resource_id),
  activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(256),
  status_code INTEGER,
  duration_ms INTEGER
);

CREATE INDEX idx_users_email ON users_system(email);
CREATE INDEX idx_users_username ON users_system(username);
CREATE INDEX idx_users_is_active ON users_system(is_active);
CREATE INDEX idx_departments_code ON departments(department_code);
CREATE INDEX idx_employee_roles_code ON employee_roles(role_code);
CREATE INDEX idx_budget_department ON department_budgets(department_id);
CREATE INDEX idx_budget_year ON department_budgets(fiscal_year);
CREATE INDEX idx_resource_owner ON resource_metadata(owner_user_id);
CREATE INDEX idx_resource_department ON resource_metadata(department_id);
CREATE INDEX idx_resource_archived ON resource_metadata(is_archived);
CREATE INDEX idx_permissions_user ON permission_assignments(user_id);
CREATE INDEX idx_permissions_role ON permission_assignments(role_id);
CREATE INDEX idx_permissions_active ON permission_assignments(is_active);
CREATE INDEX idx_activity_user ON user_activity_logs(user_id);
CREATE INDEX idx_activity_timestamp ON user_activity_logs(activity_timestamp);
CREATE INDEX idx_activity_type ON user_activity_logs(activity_type);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_developer;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_roles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budgets TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON resource_metadata TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON permission_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_activity_logs TO app_admin;

GRANT SELECT ON users_system TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employee_roles TO app_readonly;
GRANT SELECT ON department_budgets TO app_readonly;
GRANT SELECT ON resource_metadata TO app_readonly;
GRANT SELECT ON permission_assignments TO app_readonly;
GRANT SELECT ON user_activity_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON users_system TO app_developer;
GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employee_roles TO app_developer;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO app_developer;
GRANT SELECT, INSERT, UPDATE ON resource_metadata TO app_developer;
GRANT SELECT, INSERT, UPDATE ON permission_assignments TO app_developer;
GRANT SELECT, INSERT ON user_activity_logs TO app_developer;

GRANT USAGE, SELECT ON SEQUENCE users_system_user_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE employee_roles_role_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_budget_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE resource_metadata_resource_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE permission_assignments_assignment_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE user_activity_logs_activity_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE users_system_user_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employee_roles_role_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_budget_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE resource_metadata_resource_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE permission_assignments_assignment_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE user_activity_logs_activity_id_seq TO app_developer;

INSERT INTO users_system (username, email, first_name, last_name) VALUES ('admin_user', 'admin@company.local', 'System', 'Administrator');
INSERT INTO users_system (username, email, first_name, last_name) VALUES ('john_doe', 'john.doe@company.local', 'John', 'Doe');
INSERT INTO users_system (username, email, first_name, last_name) VALUES ('jane_smith', 'jane.smith@company.local', 'Jane', 'Smith');

INSERT INTO departments (department_name, department_code, description, manager_id, budget_year) VALUES ('Information Technology', 'IT', 'IT Department', 1, 2024);
INSERT INTO departments (department_name, department_code, description, manager_id, budget_year) VALUES ('Human Resources', 'HR', 'Human Resources Department', 2, 2024);
INSERT INTO departments (department_name, department_code, description, manager_id, budget_year) VALUES ('Finance', 'FIN', 'Finance Department', 3, 2024);

INSERT INTO employee_roles (role_name, role_code, description, permission_level) VALUES ('System Administrator', 'SYSADMIN', 'Full system access', 100);
INSERT INTO employee_roles (role_name, role_code, description, permission_level) VALUES ('Manager', 'MANAGER', 'Department manager', 75);
INSERT INTO employee_roles (role_name, role_code, description, permission_level) VALUES ('Employee', 'EMPLOYEE', 'Standard employee', 50);
INSERT INTO employee_roles (role_name, role_code, description, permission_level) VALUES ('Viewer', 'VIEWER', 'Read-only access', 25);

INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, budget_status) VALUES (1, 2024, 500000.00, 125000.00, 'Active');
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, budget_status) VALUES (2, 2024, 300000.00, 75000.00, 'Active');
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, budget_status) VALUES (3, 2024, 400000.00, 200000.00, 'Active');

INSERT INTO resource_metadata (resource_name, resource_type, owner_user_id, department_id, classification_level, resource_size) VALUES ('Database Server Production', 'Infrastructure', 1, 1, 'Confidential', 5368709120);
INSERT INTO resource_metadata (resource_name, resource_type, owner_user_id, department_id, classification_level, resource_size) VALUES ('Employee Records Archive', 'Data', 2, 2, 'Confidential', 1073741824);
INSERT INTO resource_metadata (resource_name, resource_type, owner_user_id, department_id, classification_level, resource_size) VALUES ('Financial Reports Q1 2024', 'Document', 3, 3, 'Restricted', 536870912);

INSERT INTO permission_assignments (user_id, role_id, department_id, is_active) VALUES (1, 1, 1, TRUE);
INSERT INTO permission_assignments (user_id, role_id, department_id, is_active) VALUES (2, 2, 2, TRUE);
INSERT INTO permission_assignments (user_id, role_id, department_id, is_active) VALUES (3, 3, 3, TRUE);

INSERT INTO user_activity_logs (user_id, activity_type, activity_description, activity_timestamp, ip_address, status_code) VALUES (1, 'LOGIN', 'User logged in from admin panel', CURRENT_TIMESTAMP, '192.168.1.100', 200);
INSERT INTO user_activity_logs (user_id, activity_type, activity_description, activity_timestamp, ip_address, status_code) VALUES (2, 'RESOURCE_ACCESS', 'Accessed employee records', CURRENT_TIMESTAMP, '192.168.1.101', 200);
INSERT INTO user_activity_logs (user_id, activity_type, activity_description, activity_timestamp, ip_address, status_code) VALUES (3, 'DATA_EXPORT', 'Exported financial report', CURRENT_TIMESTAMP, '192.168.1.102', 200);