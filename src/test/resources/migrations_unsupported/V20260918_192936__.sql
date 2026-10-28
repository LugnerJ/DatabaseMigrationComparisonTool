DROP USER IF EXISTS migration_user;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS readonly_user;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS project_team_members CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  location VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  employee_name VARCHAR(255) NOT NULL,
  employee_email VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  project_status VARCHAR(50) NOT NULL DEFAULT 'PENDING' CHECK (project_status IN ('PENDING', 'IN_PROGRESS', 'COMPLETED', 'ON_HOLD', 'CANCELLED')),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_team_members (
  team_member_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
  task_status VARCHAR(50) NOT NULL DEFAULT 'TODO' CHECK (task_status IN ('TODO', 'IN_PROGRESS', 'REVIEW', 'COMPLETED', 'BLOCKED')),
  priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM' CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  due_date DATE NOT NULL,
  completion_percentage INTEGER DEFAULT 0 CHECK (completion_percentage >= 0 AND completion_percentage <= 100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budget (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  fiscal_year INTEGER NOT NULL,
  total_budget NUMERIC(15, 2) NOT NULL,
  allocated_budget NUMERIC(15, 2) NOT NULL DEFAULT 0,
  remaining_budget NUMERIC(15, 2) NOT NULL GENERATED ALWAYS AS (total_budget - allocated_budget) STORED,
  budget_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (budget_status IN ('ACTIVE', 'FROZEN', 'ARCHIVED')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_name VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  can_select BOOLEAN DEFAULT FALSE,
  can_insert BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, permission_name, table_name)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT')),
  table_name VARCHAR(100) NOT NULL,
  row_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  performed_by VARCHAR(100) NOT NULL,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(employee_email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_tasks_status ON project_tasks(task_status);
CREATE INDEX idx_department_budget_department ON department_budget(department_id);
CREATE INDEX idx_department_budget_year ON department_budget(fiscal_year);
CREATE INDEX idx_audit_log_timestamp ON audit_log(action_timestamp);
CREATE INDEX idx_audit_log_table ON audit_log(table_name);

GRANT CONNECT ON DATABASE postgres TO migration_user;
GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO readonly_user;

GRANT USAGE ON SCHEMA public TO migration_user;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT ALL PRIVILEGES ON departments TO migration_user;
GRANT ALL PRIVILEGES ON employees TO migration_user;
GRANT ALL PRIVILEGES ON projects TO migration_user;
GRANT ALL PRIVILEGES ON project_team_members TO migration_user;
GRANT ALL PRIVILEGES ON project_tasks TO migration_user;
GRANT ALL PRIVILEGES ON department_budget TO migration_user;
GRANT ALL PRIVILEGES ON user_permissions TO migration_user;
GRANT ALL PRIVILEGES ON audit_log TO migration_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_team_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON department_budget TO app_admin;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_admin;
GRANT SELECT ON audit_log TO app_admin;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_team_members TO readonly_user;
GRANT SELECT ON project_tasks TO readonly_user;
GRANT SELECT ON department_budget TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

INSERT INTO user_permissions (role_name, permission_name, table_name, can_select, can_insert, can_update, can_delete) VALUES
('migration_user', 'full_access_departments', 'departments', TRUE, TRUE, TRUE, TRUE),
('migration_user', 'full_access_employees', 'employees', TRUE, TRUE, TRUE, TRUE),
('migration_user', 'full_access_projects', 'projects', TRUE, TRUE, TRUE, TRUE),
('app_admin', 'read_write_departments', 'departments', TRUE, TRUE, TRUE, FALSE),
('app_admin', 'read_write_employees', 'employees', TRUE, TRUE, TRUE, FALSE),
('app_admin', 'read_write_projects', 'projects', TRUE, TRUE, TRUE, FALSE),
('readonly_user', 'read_only_departments', 'departments', TRUE, FALSE, FALSE, FALSE),
('readonly_user', 'read_only_employees', 'employees', TRUE, FALSE, FALSE, FALSE),
('readonly_user', 'read_only_projects', 'projects', TRUE, FALSE, FALSE, FALSE);