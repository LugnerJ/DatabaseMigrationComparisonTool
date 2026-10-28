DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_hierarchy CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code CHAR(3) NOT NULL UNIQUE,
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  description TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  employee_name VARCHAR(255) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id) ON DELETE RESTRICT,
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  salary_amount NUMERIC(12, 2) NOT NULL CHECK (salary_amount > 0),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  manager_id INTEGER REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL,
  assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assignment_end_date DATE,
  allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  is_billable BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_code, assignment_start_date)
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id) ON DELETE RESTRICT,
  fiscal_year INTEGER NOT NULL CHECK (fiscal_year >= 2000 AND fiscal_year <= 2100),
  total_budget_amount NUMERIC(15, 2) NOT NULL CHECK (total_budget_amount >= 0),
  allocated_amount NUMERIC(15, 2) NOT NULL DEFAULT 0 CHECK (allocated_amount >= 0),
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (total_budget_amount - allocated_amount) STORED,
  budget_status VARCHAR(50) NOT NULL DEFAULT 'DRAFT',
  reviewed_by INTEGER REFERENCES employee_records(employee_id) ON DELETE SET NULL,
  approved_date TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(division_id, fiscal_year)
);

CREATE TABLE role_hierarchy (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  parent_role_id INTEGER REFERENCES role_hierarchy(role_id) ON DELETE RESTRICT,
  role_level INTEGER NOT NULL CHECK (role_level >= 0 AND role_level <= 10),
  is_system_role BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_hierarchy(role_id) ON DELETE RESTRICT,
  resource_name VARCHAR(255) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  can_create BOOLEAN NOT NULL DEFAULT FALSE,
  can_read BOOLEAN NOT NULL DEFAULT FALSE,
  can_update BOOLEAN NOT NULL DEFAULT FALSE,
  can_delete BOOLEAN NOT NULL DEFAULT FALSE,
  can_execute BOOLEAN NOT NULL DEFAULT FALSE,
  granted_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  effective_until TIMESTAMP,
  granted_by INTEGER REFERENCES employee_records(employee_id) ON DELETE SET NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, resource_name, action_type)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  action_performed VARCHAR(255) NOT NULL,
  table_affected VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_values JSON,
  new_values JSON,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status_code VARCHAR(10),
  error_message TEXT,
  execution_duration_ms INTEGER,
  audit_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  session_id VARCHAR(100)
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_employee_active ON employee_records(is_active);
CREATE INDEX idx_project_employee ON project_assignments(employee_id);
CREATE INDEX idx_project_dates ON project_assignments(assignment_start_date, assignment_end_date);
CREATE INDEX idx_budget_division_year ON department_budgets(division_id, fiscal_year);
CREATE INDEX idx_budget_status ON department_budgets(budget_status);
CREATE INDEX idx_permission_role ON user_permissions(role_id);
CREATE INDEX idx_permission_resource ON user_permissions(resource_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(audit_timestamp);
CREATE INDEX idx_audit_table ON audit_logs(table_affected);
CREATE INDEX idx_role_level ON role_hierarchy(role_level);

GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite, app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

INSERT INTO role_hierarchy (role_name, role_description, role_level, is_system_role) VALUES
  ('SYSTEM_ADMIN', 'System Administrator with full access', 10, TRUE),
  ('DEPARTMENT_HEAD', 'Department head with administrative privileges', 7, FALSE),
  ('MANAGER', 'Project or team manager with supervisory rights', 5, FALSE),
  ('EMPLOYEE', 'Standard employee with read and limited write access', 2, FALSE),
  ('GUEST', 'Guest user with read-only access', 0, FALSE);

INSERT INTO user_permissions (role_id, resource_name, action_type, can_create, can_read, can_update, can_delete) 
SELECT role_id, 'EMPLOYEE_RECORDS', 'MANAGE', TRUE, TRUE, TRUE, TRUE FROM role_hierarchy WHERE role_name = 'SYSTEM_ADMIN';

INSERT INTO user_permissions (role_id, resource_name, action_type, can_create, can_read, can_update, can_delete) 
SELECT role_id, 'DEPARTMENT_BUDGETS', 'MANAGE', TRUE, TRUE, TRUE, TRUE FROM role_hierarchy WHERE role_name = 'SYSTEM_ADMIN';

INSERT INTO user_permissions (role_id, resource_name, action_type, can_create, can_read, can_update, can_delete) 
SELECT role_id, 'EMPLOYEE_RECORDS', 'MANAGE', TRUE, TRUE, TRUE, FALSE FROM role_hierarchy WHERE role_name = 'DEPARTMENT_HEAD';

INSERT INTO user_permissions (role_id, resource_name, action_type, can_create, can_read, can_update, can_delete) 
SELECT role_id, 'PROJECT_ASSIGNMENTS', 'MANAGE', TRUE, TRUE, TRUE, FALSE FROM role_hierarchy WHERE role_name = 'MANAGER';

INSERT INTO user_permissions (role_id, resource_name, action_type, can_create, can_read, can_update, can_delete) 
SELECT role_id, 'EMPLOYEE_RECORDS', 'MANAGE', FALSE, TRUE, FALSE, FALSE FROM role_hierarchy WHERE role_name = 'EMPLOYEE';

INSERT INTO user_permissions (role_id, resource_name, action_type, can_create, can_read, can_update, can_delete) 
SELECT role_id, 'EMPLOYEE_RECORDS', 'MANAGE', FALSE, TRUE, FALSE, FALSE FROM role_hierarchy WHERE role_name = 'GUEST';