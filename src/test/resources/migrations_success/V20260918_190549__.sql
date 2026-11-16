DROP TABLE IF EXISTS audit_log CASCADE;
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
  description TEXT,
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  salary NUMERIC(12, 2) NOT NULL,
  hire_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  budget NUMERIC(15, 2),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_in_project VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
  role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  permission_level VARCHAR(50) NOT NULL,
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_current BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  resource_type VARCHAR(100) NOT NULL,
  resource_id INTEGER,
  action VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_date TIMESTAMP,
  granted_by_employee_id INTEGER REFERENCES employees(employee_id),
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_log (
  log_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(employee_id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_current ON role_assignments(is_current);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_is_active ON user_permissions(is_active);
CREATE INDEX idx_audit_log_employee_id ON audit_log(employee_id);
CREATE INDEX idx_audit_log_action_timestamp ON audit_log(action_timestamp);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO app_admin;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT USAGE ON SEQUENCE project_assignments_assignment_id_seq TO app_admin;
GRANT USAGE ON SEQUENCE role_assignments_role_id_seq TO app_admin;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT USAGE ON SEQUENCE audit_log_log_id_seq TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_assignments TO app_user;
GRANT INSERT ON project_assignments TO app_user;
GRANT UPDATE ON project_assignments TO app_user;
GRANT SELECT ON role_assignments TO app_user;
GRANT SELECT ON user_permissions TO app_user;
GRANT INSERT ON audit_log TO app_user;

GRANT USAGE ON SEQUENCE project_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_log_log_id_seq TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;