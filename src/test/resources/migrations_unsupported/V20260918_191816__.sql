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
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'PLANNING',
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2),
  assignment_date DATE NOT NULL,
  end_assignment_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  revoked_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoke_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  created_by VARCHAR(100),
  UNIQUE(role_name, resource_name, action_type)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(10) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(100),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_active ON role_assignments(is_active);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_user_permissions_is_active ON user_permissions(is_active);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_record_id ON audit_logs(record_id);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

INSERT INTO departments (department_name, description) VALUES ('Engineering', 'Software and hardware development department');
INSERT INTO departments (department_name, description) VALUES ('Sales', 'Sales and business development department');
INSERT INTO departments (department_name, description) VALUES ('Human Resources', 'HR and personnel management department');

INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'employees', 'CREATE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'employees', 'READ', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'employees', 'UPDATE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'employees', 'DELETE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('USER', 'employees', 'READ', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('USER', 'employees', 'UPDATE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('READONLY', 'employees', 'READ', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'projects', 'CREATE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'projects', 'READ', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'projects', 'UPDATE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('ADMIN', 'projects', 'DELETE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('USER', 'projects', 'READ', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('USER', 'projects', 'UPDATE', 'system');
INSERT INTO user_permissions (role_name, resource_name, action_type, created_by) VALUES ('READONLY', 'projects', 'READ', 'system');

COMMIT;