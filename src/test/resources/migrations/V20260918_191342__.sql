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
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) CHECK (salary > 0),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) CHECK (budget >= 0),
  status VARCHAR(50) NOT NULL CHECK (status IN ('PLANNING', 'ACTIVE', 'PAUSED', 'COMPLETED', 'CANCELLED')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role_name VARCHAR(100) NOT NULL CHECK (role_name IN ('MANAGER', 'DEVELOPER', 'ANALYST', 'DESIGNER', 'TESTER', 'ARCHITECT')),
  assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
  end_date DATE,
  is_lead BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id, role_name)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) NOT NULL CHECK (permission_type IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE', 'ALL')),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(255) NOT NULL DEFAULT 'system_admin',
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(user_name, table_name, permission_type)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation VARCHAR(50) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE')),
  user_name VARCHAR(255) NOT NULL,
  affected_rows INTEGER DEFAULT 1,
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  details TEXT,
  ip_address VARCHAR(45),
  session_id UUID
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_project_id ON role_assignments(project_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_user_permissions_user_name ON user_permissions(user_name);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT ON user_permissions TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_role_assignment_id_seq TO app_admin, app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

INSERT INTO departments (department_name, department_code, budget) VALUES ('Engineering', 'ENG', 500000.00) ON CONFLICT DO NOTHING;
INSERT INTO departments (department_name, department_code, budget) VALUES ('Human Resources', 'HR', 150000.00) ON CONFLICT DO NOTHING;
INSERT INTO departments (department_name, department_code, budget) VALUES ('Finance', 'FIN', 200000.00) ON CONFLICT DO NOTHING;
INSERT INTO departments (department_name, department_code, budget) VALUES ('Marketing', 'MKT', 300000.00) ON CONFLICT DO NOTHING;

INSERT INTO user_permissions (user_name, table_name, permission_type, granted_by) VALUES ('app_admin', 'employees', 'ALL', 'system_admin') ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (user_name, table_name, permission_type, granted_by) VALUES ('app_user', 'employees', 'SELECT', 'system_admin') ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (user_name, table_name, permission_type, granted_by) VALUES ('app_readonly', 'departments', 'SELECT', 'system_admin') ON CONFLICT DO NOTHING;

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE role_assignments OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON role_assignments FROM PUBLIC;
REVOKE ALL ON user_permissions FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;