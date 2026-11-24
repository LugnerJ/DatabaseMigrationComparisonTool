DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS readonly_user;
DROP ROLE IF EXISTS admin_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  establishment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  region_code VARCHAR(10),
  cost_center VARCHAR(50) UNIQUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  department_id INTEGER REFERENCES departments(department_id),
  job_title VARCHAR(150),
  manager_employee_id INTEGER REFERENCES employees(employee_id),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  last_review_date DATE,
  performance_rating NUMERIC(3, 1),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'PLANNING',
  priority_level VARCHAR(20) DEFAULT 'MEDIUM',
  lead_employee_id INTEGER REFERENCES employees(employee_id),
  created_by_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00,
  risk_assessment_score NUMERIC(3, 1),
  resource_allocation_status VARCHAR(100)
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assignment_date DATE DEFAULT CURRENT_DATE,
  role_on_project VARCHAR(100) NOT NULL,
  hours_allocated_weekly NUMERIC(5, 2),
  assignment_status VARCHAR(50) DEFAULT 'ACTIVE',
  completion_date DATE,
  performance_contribution_score NUMERIC(3, 1),
  UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE DEFAULT CURRENT_DATE,
  expiration_date DATE,
  assignment_reason TEXT,
  approved_by_employee_id INTEGER REFERENCES employees(employee_id),
  approval_date TIMESTAMP,
  is_temporary BOOLEAN DEFAULT FALSE,
  temporary_duration_days INTEGER
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  permission_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100),
  access_level VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by_employee_id INTEGER REFERENCES employees(employee_id),
  revoke_date TIMESTAMP,
  revoked_by_employee_id INTEGER REFERENCES employees(employee_id),
  permission_status VARCHAR(50) DEFAULT 'ACTIVE',
  justification_notes TEXT,
  UNIQUE(employee_id, permission_name, resource_type)
);

CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  record_id INTEGER,
  employee_id_modified INTEGER REFERENCES employees(employee_id),
  old_values TEXT,
  new_values TEXT,
  modification_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  change_description TEXT,
  affected_columns VARCHAR(500)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email_address ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_modification_timestamp ON audit_logs(modification_timestamp);
CREATE INDEX idx_audit_logs_employee_id_modified ON audit_logs(employee_id_modified);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;
GRANT SELECT ON role_assignments TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;
GRANT ALL PRIVILEGES ON role_assignments TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;