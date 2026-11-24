DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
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
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  manager_name VARCHAR(255),
  location VARCHAR(255),
  is_active BOOLEAN DEFAULT true
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  job_title VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  manager_id INTEGER REFERENCES employees(employee_id),
  employment_type VARCHAR(50) DEFAULT 'Full-Time',
  performance_score NUMERIC(3, 2)
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  lead_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'Planning',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  priority_level VARCHAR(20) DEFAULT 'Medium',
  resource_count INTEGER DEFAULT 0,
  completion_percentage NUMERIC(3, 2) DEFAULT 0.00
);

CREATE TABLE resource_access (
  access_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
  access_level VARCHAR(50) NOT NULL CHECK (access_level IN ('Viewer', 'Editor', 'Administrator')),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by_employee_id INTEGER REFERENCES employees(employee_id),
  access_expiry_date DATE,
  is_revoked BOOLEAN DEFAULT false,
  revoked_at TIMESTAMP,
  revoked_reason TEXT
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
  permission_type VARCHAR(100) NOT NULL,
  permission_description TEXT,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by_employee_id INTEGER REFERENCES employees(employee_id),
  expiry_date DATE,
  is_active BOOLEAN DEFAULT true,
  requires_approval BOOLEAN DEFAULT false,
  approval_status VARCHAR(50) DEFAULT 'Pending'
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  employee_id INTEGER REFERENCES employees(employee_id),
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  transaction_id VARCHAR(100),
  affected_row_count INTEGER DEFAULT 1
);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE resource_access TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE resource_access_access_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_log_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE resource_access TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_permissions TO app_user;
GRANT INSERT ON TABLE audit_logs TO app_user;

GRANT SELECT ON SEQUENCE departments_department_id_seq TO app_user;
GRANT SELECT ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT SELECT ON SEQUENCE projects_project_id_seq TO app_user;
GRANT SELECT ON SEQUENCE resource_access_access_id_seq TO app_user;
GRANT SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT SELECT ON SEQUENCE audit_logs_log_id_seq TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE resource_access TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

GRANT SELECT ON SEQUENCE departments_department_id_seq TO app_readonly;
GRANT SELECT ON SEQUENCE employees_employee_id_seq TO app_readonly;
GRANT SELECT ON SEQUENCE projects_project_id_seq TO app_readonly;
GRANT SELECT ON SEQUENCE resource_access_access_id_seq TO app_readonly;
GRANT SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_readonly;
GRANT SELECT ON SEQUENCE audit_logs_log_id_seq TO app_readonly;

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead_employee ON projects(lead_employee_id);
CREATE INDEX idx_resource_access_employee ON resource_access(employee_id);
CREATE INDEX idx_resource_access_project ON resource_access(project_id);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE resource_access OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;