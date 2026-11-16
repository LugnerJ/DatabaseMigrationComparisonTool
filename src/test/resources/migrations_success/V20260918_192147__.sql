DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  salary_amount NUMERIC(12, 2) CHECK (salary_amount >= 0),
  hire_date DATE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  budget_amount NUMERIC(15, 2) CHECK (budget_amount >= 0),
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  project_status VARCHAR(50) DEFAULT 'planned',
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_projects (
  employee_project_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role_assignment VARCHAR(100) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE department_budget (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  allocated_budget NUMERIC(15, 2) CHECK (allocated_budget >= 0),
  spent_budget NUMERIC(15, 2) CHECK (spent_budget >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(100) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, resource_name, permission_type)
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  actor_role VARCHAR(100),
  old_values TEXT,
  new_values TEXT,
  change_description TEXT,
  is_sensitive BOOLEAN DEFAULT FALSE
);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE department_budget TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE department_budget TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT SELECT, INSERT ON TABLE audit_log TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE employee_projects TO app_readonly;
GRANT SELECT ON TABLE department_budget TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employee_projects_employee_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE department_budget_budget_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_log_audit_id_seq TO app_admin;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employee_projects_employee_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE department_budget_budget_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_log_audit_id_seq TO app_user;

INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete)
VALUES
  ('app_admin', 'departments', 'full_access', TRUE, TRUE, TRUE, TRUE),
  ('app_admin', 'employees', 'full_access', TRUE, TRUE, TRUE, TRUE),
  ('app_admin', 'projects', 'full_access', TRUE, TRUE, TRUE, TRUE),
  ('app_user', 'departments', 'read_write', FALSE, TRUE, TRUE, FALSE),
  ('app_user', 'employees', 'read_write', FALSE, TRUE, TRUE, FALSE),
  ('app_user', 'projects', 'read_write', FALSE, TRUE, TRUE, FALSE),
  ('app_readonly', 'departments', 'read_only', FALSE, TRUE, FALSE, FALSE),
  ('app_readonly', 'employees', 'read_only', FALSE, TRUE, FALSE, FALSE),
  ('app_readonly', 'projects', 'read_only', FALSE, TRUE, FALSE, FALSE);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email_address ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
CREATE INDEX idx_department_budget_department_id ON department_budget(department_id);
CREATE INDEX idx_department_budget_fiscal_year ON department_budget(fiscal_year);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_action_timestamp ON audit_log(action_timestamp);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);