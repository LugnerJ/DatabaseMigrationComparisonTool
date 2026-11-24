DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access_logs CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(128) NOT NULL,
  last_name VARCHAR(128) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) CHECK (salary > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(128) NOT NULL UNIQUE,
  manager_id INTEGER REFERENCES employees(employee_id),
  location VARCHAR(255),
  established_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(12, 2) CHECK (budget >= 0),
  status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  assignment_date DATE NOT NULL,
  hours_allocated NUMERIC(5, 2) CHECK (hours_allocated > 0),
  role VARCHAR(128),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(12, 2) CHECK (allocated_amount > 0),
  spent_amount NUMERIC(12, 2) DEFAULT 0 CHECK (spent_amount >= 0),
  approved_by INTEGER REFERENCES employees(employee_id),
  approval_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL,
  resource_type VARCHAR(64) NOT NULL,
  resource_id INTEGER,
  permission_level VARCHAR(32) NOT NULL CHECK (permission_level IN ('view', 'edit', 'delete', 'admin')),
  granted_by VARCHAR(128) NOT NULL,
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL,
  action_type VARCHAR(64) NOT NULL,
  table_name VARCHAR(128) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  execution_time INTERVAL,
  status VARCHAR(32) DEFAULT 'success' CHECK (status IN ('success', 'failure', 'warning')),
  error_message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access_logs (
  access_id SERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL,
  resource_type VARCHAR(64) NOT NULL,
  resource_id INTEGER NOT NULL,
  access_type VARCHAR(32) NOT NULL CHECK (access_type IN ('read', 'write', 'execute')),
  access_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  response_time_ms INTEGER CHECK (response_time_ms >= 0),
  success BOOLEAN DEFAULT TRUE,
  denial_reason VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
CREATE INDEX idx_department_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_user_permissions_username ON user_permissions(username);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_type, resource_id);
CREATE INDEX idx_audit_logs_username ON audit_logs(username);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_resource_access_logs_username ON resource_access_logs(username);
CREATE INDEX idx_resource_access_logs_timestamp ON resource_access_logs(access_timestamp);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON department_budgets TO app_admin;
GRANT ALL PRIVILEGES ON user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON resource_access_logs TO app_admin;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO app_user;
GRANT SELECT ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT SELECT, INSERT ON resource_access_logs TO app_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON department_budgets TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;
GRANT SELECT ON resource_access_logs TO app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO app_admin;