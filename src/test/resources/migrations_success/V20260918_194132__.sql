DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) CHECK (salary > 0),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  job_title VARCHAR(150) NOT NULL
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  budget_allocated NUMERIC(15, 2) CHECK (budget_allocated >= 0),
  project_status VARCHAR(50) DEFAULT 'active',
  created_by INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role_name VARCHAR(100) NOT NULL,
  assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  CONSTRAINT unique_employee_project_role UNIQUE (employee_id, project_id, role_name)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_assignment_id INTEGER NOT NULL REFERENCES role_assignments(role_assignment_id),
  permission_type VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by_user VARCHAR(100),
  expires_at TIMESTAMP,
  CONSTRAINT valid_permission_types CHECK (permission_type IN ('view', 'edit', 'admin', 'execute'))
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  affected_record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  CONSTRAINT valid_operation_type CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE'))
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_created_by ON projects(created_by);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_project ON role_assignments(project_id);
CREATE INDEX idx_role_assignments_is_active ON role_assignments(is_active);
CREATE INDEX idx_user_permissions_role_assignment ON user_permissions(role_assignment_id);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_type);
CREATE INDEX idx_user_permissions_expires ON user_permissions(expires_at);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_name);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_log_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE role_assignments TO app_user;
GRANT SELECT, INSERT ON TABLE user_permissions TO app_user;
GRANT SELECT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE role_assignments TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE role_assignments OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

ALTER SEQUENCE departments_department_id_seq OWNER TO app_admin;
ALTER SEQUENCE employees_employee_id_seq OWNER TO app_admin;
ALTER SEQUENCE projects_project_id_seq OWNER TO app_admin;
ALTER SEQUENCE role_assignments_role_assignment_id_seq OWNER TO app_admin;
ALTER SEQUENCE user_permissions_permission_id_seq OWNER TO app_admin;
ALTER SEQUENCE audit_logs_audit_log_id_seq OWNER TO app_admin;

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE role_assignments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE user_permissions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM PUBLIC;

REVOKE ALL PRIVILEGES ON SEQUENCE departments_department_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE projects_project_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE audit_logs_audit_log_id_seq FROM PUBLIC;

INSERT INTO departments (department_name, department_description, is_active) VALUES
  ('Engineering', 'Software and hardware engineering department', TRUE),
  ('Human Resources', 'HR and recruitment department', TRUE),
  ('Finance', 'Financial management and accounting', TRUE);

INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, manager_id, job_title, is_active) VALUES
  ('John', 'Smith', 'john.smith@company.com', '+1-555-0101', '2020-01-15', 85000.00, 1, NULL, 'Engineering Manager', TRUE),
  ('Sarah', 'Johnson', 'sarah.johnson@company.com', '+1-555-0102', '2021-03-20', 72000.00, 1, 1, 'Senior Developer', TRUE),
  ('Michael', 'Brown', 'michael.brown@company.com', '+1-555-0103', '2021-06-10', 65000.00, 1, 1, 'Junior Developer', TRUE);

INSERT INTO projects (project_name, project_description, start_date, end_date, department_id, budget_allocated, project_status, created_by) VALUES
  ('Mobile App Development', 'Development of company mobile application', '2024-01-01', '2024-12-31', 1, 150000.00, 'active', 1),
  ('HR System Upgrade', 'Upgrade human resources management system', '2024-02-01', '2024-08-31', 2, 75000.00, 'active', 3);