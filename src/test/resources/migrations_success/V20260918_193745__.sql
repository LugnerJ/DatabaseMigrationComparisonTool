DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
DROP SCHEMA IF EXISTS application_schema;

CREATE SCHEMA application_schema;

CREATE TABLE application_schema.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  is_active BOOLEAN NOT NULL DEFAULT true
);

CREATE TABLE application_schema.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES application_schema.departments(department_id),
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  salary NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
  job_title VARCHAR(150) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  employee_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE application_schema.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES application_schema.departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) NOT NULL DEFAULT 'planning',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  project_owner_id INTEGER REFERENCES application_schema.employees(employee_id)
);

CREATE TABLE application_schema.project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES application_schema.projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES application_schema.employees(employee_id),
  assigned_role VARCHAR(100) NOT NULL,
  hours_allocated NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
  assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assignment_end_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE application_schema.role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES application_schema.employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  permission_level INTEGER NOT NULL DEFAULT 1,
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT true
);

CREATE TABLE application_schema.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_name VARCHAR(150) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  can_create BOOLEAN NOT NULL DEFAULT false,
  can_read BOOLEAN NOT NULL DEFAULT false,
  can_update BOOLEAN NOT NULL DEFAULT false,
  can_delete BOOLEAN NOT NULL DEFAULT false,
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, permission_name, resource_type)
);

CREATE TABLE application_schema.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(150) NOT NULL,
  operation_type VARCHAR(10) NOT NULL,
  record_id INTEGER,
  changed_by VARCHAR(150),
  change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  operation_status VARCHAR(50) DEFAULT 'success'
);

CREATE INDEX idx_employees_department_id ON application_schema.employees(department_id);
CREATE INDEX idx_employees_email ON application_schema.employees(email_address);
CREATE INDEX idx_projects_department_id ON application_schema.projects(department_id);
CREATE INDEX idx_projects_status ON application_schema.projects(status);
CREATE INDEX idx_project_assignments_project_id ON application_schema.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON application_schema.project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON application_schema.role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON application_schema.user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON application_schema.audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON application_schema.audit_logs(change_timestamp);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA application_schema TO app_user, readonly_user, admin_user;

GRANT SELECT, INSERT, UPDATE ON application_schema.departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON application_schema.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON application_schema.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON application_schema.project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON application_schema.role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON application_schema.user_permissions TO app_user;
GRANT SELECT, INSERT ON application_schema.audit_logs TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA application_schema TO app_user;

GRANT SELECT ON application_schema.departments TO readonly_user;
GRANT SELECT ON application_schema.employees TO readonly_user;
GRANT SELECT ON application_schema.projects TO readonly_user;
GRANT SELECT ON application_schema.project_assignments TO readonly_user;
GRANT SELECT ON application_schema.role_assignments TO readonly_user;
GRANT SELECT ON application_schema.user_permissions TO readonly_user;
GRANT SELECT ON application_schema.audit_logs TO readonly_user;

GRANT ALL PRIVILEGES ON SCHEMA application_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA application_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA application_schema TO admin_user;

INSERT INTO application_schema.departments (department_name, department_code, budget, description) VALUES
('Engineering', 'ENG', 500000.00, 'Software and infrastructure development'),
('Marketing', 'MKT', 250000.00, 'Brand and digital marketing'),
('Human Resources', 'HR', 150000.00, 'Personnel and recruitment management');

INSERT INTO application_schema.user_permissions (role_name, permission_name, resource_type, can_create, can_read, can_update, can_delete) VALUES
('admin', 'full_access', 'all_resources', true, true, true, true),
('manager', 'manage_employees', 'employees', false, true, true, false),
('manager', 'view_projects', 'projects', false, true, false, false),
('employee', 'view_own_assignments', 'project_assignments', false, true, false, false),
('viewer', 'read_only_access', 'all_resources', false, true, false, false);