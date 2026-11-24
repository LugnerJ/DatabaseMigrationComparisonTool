DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS app_viewer;
DROP ROLE IF EXISTS app_service_user;

CREATE ROLE app_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH NOLOGIN;
CREATE ROLE app_developer WITH NOLOGIN;
CREATE ROLE app_admin WITH NOLOGIN;

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CHECK (salary > 0)
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  budget NUMERIC(15, 2) NOT NULL,
  location VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CHECK (budget >= 0)
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(50) NOT NULL DEFAULT 'active',
  budget NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CHECK (end_date IS NULL OR end_date >= start_date),
  CHECK (budget IS NULL OR budget > 0)
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  assigned_date DATE NOT NULL,
  role_title VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (employee_id, department_id)
);

CREATE TABLE employee_projects (
  employee_project_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  assignment_date DATE NOT NULL,
  hours_allocated NUMERIC(8, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (employee_id, project_id),
  CHECK (hours_allocated IS NULL OR hours_allocated > 0)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  resource_name VARCHAR(255) NOT NULL,
  permission_level VARCHAR(50) NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(255),
  CHECK (permission_level IN ('read', 'write', 'delete', 'admin'))
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id),
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(20) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);

GRANT USAGE ON SCHEMA public TO app_service_user;
GRANT USAGE ON SCHEMA public TO app_viewer;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON employees TO app_viewer;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON department_assignments TO app_viewer;
GRANT SELECT ON employee_projects TO app_viewer;
GRANT SELECT ON user_permissions TO app_viewer;
GRANT SELECT ON audit_logs TO app_viewer;

GRANT SELECT, INSERT, UPDATE ON users TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_developer;
GRANT SELECT, INSERT ON audit_logs TO app_developer;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE department_assignments_assignment_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE department_assignments_assignment_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE department_assignments_assignment_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_viewer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_employees_user_id ON employees(user_id);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_departments_created_at ON departments(created_at);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_department_assignments_employee_id ON department_assignments(employee_id);
CREATE INDEX idx_department_assignments_department_id ON department_assignments(department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_resource_name ON user_permissions(resource_name);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_timestamp ON audit_logs(operation_timestamp);

GRANT app_viewer TO app_service_user;
GRANT app_developer TO app_service_user;

ALTER TABLE users OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE department_assignments OWNER TO app_admin;
ALTER TABLE employee_projects OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;