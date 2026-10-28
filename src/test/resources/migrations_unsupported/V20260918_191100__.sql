DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
  hire_date DATE NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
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
  budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0),
  status VARCHAR(50) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'completed', 'on_hold', 'cancelled')),
  project_manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access (
  access_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  access_level VARCHAR(50) NOT NULL CHECK (access_level IN ('viewer', 'contributor', 'editor', 'admin')),
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by_employee_id INTEGER REFERENCES employees(employee_id),
  revoked_at TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  permission_type VARCHAR(100) NOT NULL CHECK (permission_type IN ('create_project', 'delete_project', 'manage_users', 'view_reports', 'edit_budget', 'approve_expenses')),
  resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('projects', 'employees', 'departments', 'budgets', 'reports')),
  is_granted BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  UNIQUE(employee_id, permission_type, resource_type)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(employee_id),
  action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('create', 'read', 'update', 'delete', 'permission_grant', 'permission_revoke')),
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  description TEXT
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_project_manager_id ON projects(project_manager_id);
CREATE INDEX idx_resource_access_employee_id ON resource_access(employee_id);
CREATE INDEX idx_resource_access_project_id ON resource_access(project_id);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_permission_type ON user_permissions(permission_type);
CREATE INDEX idx_audit_logs_employee_id ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_access TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON resource_access TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON resource_access TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO readonly_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO admin_user;