DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  employment_status VARCHAR(50) CHECK (employment_status IN ('active', 'inactive', 'on_leave', 'terminated'))
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  budget NUMERIC(15, 2),
  status VARCHAR(50) CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  role_level INTEGER CHECK (role_level BETWEEN 1 AND 10),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_current BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  action VARCHAR(50) CHECK (action IN ('create', 'read', 'update', 'delete', 'execute')),
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  granted_by VARCHAR(100),
  UNIQUE(role_name, permission_name, resource_type, action)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation VARCHAR(50) CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER,
  user_name VARCHAR(100),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_current ON role_assignments(is_current);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_user_permissions_active ON user_permissions(is_active);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_name);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE project_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO app_user;
GRANT SELECT ON TABLE role_assignments TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT INSERT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_id_seq TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_assignments TO app_readonly;
GRANT SELECT ON TABLE role_assignments TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

INSERT INTO user_permissions (role_name, permission_name, resource_type, action, granted_by, is_active) VALUES
('admin', 'manage_departments', 'departments', 'create', 'system', TRUE),
('admin', 'manage_departments', 'departments', 'read', 'system', TRUE),
('admin', 'manage_departments', 'departments', 'update', 'system', TRUE),
('admin', 'manage_departments', 'departments', 'delete', 'system', TRUE),
('admin', 'manage_employees', 'employees', 'create', 'system', TRUE),
('admin', 'manage_employees', 'employees', 'read', 'system', TRUE),
('admin', 'manage_employees', 'employees', 'update', 'system', TRUE),
('admin', 'manage_employees', 'employees', 'delete', 'system', TRUE),
('admin', 'manage_projects', 'projects', 'create', 'system', TRUE),
('admin', 'manage_projects', 'projects', 'read', 'system', TRUE),
('admin', 'manage_projects', 'projects', 'update', 'system', TRUE),
('admin', 'manage_projects', 'projects', 'delete', 'system', TRUE),
('user', 'view_departments', 'departments', 'read', 'system', TRUE),
('user', 'view_employees', 'employees', 'read', 'system', TRUE),
('user', 'create_projects', 'projects', 'create', 'system', TRUE),
('user', 'edit_projects', 'projects', 'update', 'system', TRUE),
('user', 'view_projects', 'projects', 'read', 'system', TRUE),
('readonly', 'view_all', 'departments', 'read', 'system', TRUE),
('readonly', 'view_all', 'employees', 'read', 'system', TRUE),
('readonly', 'view_all', 'projects', 'read', 'system', TRUE),
('readonly', 'view_all', 'audit_logs', 'read', 'system', TRUE);