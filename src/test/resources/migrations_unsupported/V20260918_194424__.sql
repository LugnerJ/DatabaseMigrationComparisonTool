DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS task_management CASCADE;
DROP TABLE IF EXISTS team_members CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  manager_email VARCHAR(255),
  description TEXT,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  job_title VARCHAR(150) NOT NULL,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  manager_id INTEGER REFERENCES employees(employee_id) ON DELETE SET NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(300) NOT NULL,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  project_lead_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  start_date DATE NOT NULL,
  expected_end_date DATE,
  actual_end_date DATE,
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
  priority VARCHAR(50) NOT NULL DEFAULT 'MEDIUM',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_on_project VARCHAR(150) NOT NULL,
  allocation_percentage NUMERIC(5, 2) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE task_management (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  task_title VARCHAR(300) NOT NULL,
  task_description TEXT,
  assigned_to_employee_id INTEGER REFERENCES employees(employee_id) ON DELETE SET NULL,
  task_status VARCHAR(50) NOT NULL DEFAULT 'TODO',
  priority_level VARCHAR(50) NOT NULL DEFAULT 'NORMAL',
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  due_date DATE,
  completion_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
  team_member_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  team_name VARCHAR(200) NOT NULL,
  team_role VARCHAR(150) NOT NULL,
  join_date DATE NOT NULL,
  leave_date DATE,
  is_team_lead BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_name VARCHAR(200) NOT NULL,
  role_description TEXT,
  assignment_date DATE NOT NULL,
  expiration_date DATE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(200) NOT NULL,
  permission_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  can_create BOOLEAN NOT NULL DEFAULT FALSE,
  can_read BOOLEAN NOT NULL DEFAULT FALSE,
  can_update BOOLEAN NOT NULL DEFAULT FALSE,
  can_delete BOOLEAN NOT NULL DEFAULT FALSE,
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, permission_name, resource_type, action_type)
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  action_performed VARCHAR(300) NOT NULL,
  table_name VARCHAR(150),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status VARCHAR(50) NOT NULL DEFAULT 'SUCCESS'
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_project_lead_id ON projects(project_lead_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_task_management_project_id ON task_management(project_id);
CREATE INDEX idx_task_management_assigned_to ON task_management(assigned_to_employee_id);
CREATE INDEX idx_task_management_status ON task_management(task_status);
CREATE INDEX idx_team_members_employee_id ON team_members(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_name);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON task_management TO app_readonly;
GRANT SELECT ON team_members TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON task_management TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON team_members TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_readwrite;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_management TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO user_permissions (role_name, permission_name, resource_type, action_type, can_read, can_create, can_update, can_delete) VALUES
('VIEWER', 'view_departments', 'departments', 'READ', TRUE, FALSE, FALSE, FALSE),
('VIEWER', 'view_employees', 'employees', 'READ', TRUE, FALSE, FALSE, FALSE),
('VIEWER', 'view_projects', 'projects', 'READ', TRUE, FALSE, FALSE, FALSE),
('VIEWER', 'view_tasks', 'tasks', 'READ', TRUE, FALSE, FALSE, FALSE),
('EDITOR', 'edit_departments', 'departments', 'UPDATE', TRUE, TRUE, TRUE, FALSE),
('EDITOR', 'edit_employees', 'employees', 'UPDATE', TRUE, TRUE, TRUE, FALSE),
('EDITOR', 'edit_projects', 'projects', 'UPDATE', TRUE, TRUE, TRUE, FALSE),
('EDITOR', 'edit_tasks', 'tasks', 'UPDATE', TRUE, TRUE, TRUE, FALSE),
('ADMINISTRATOR', 'admin_departments', 'departments', 'FULL', TRUE, TRUE, TRUE, TRUE),
('ADMINISTRATOR', 'admin_employees', 'employees', 'FULL', TRUE, TRUE, TRUE, TRUE),
('ADMINISTRATOR', 'admin_projects', 'projects', 'FULL', TRUE, TRUE, TRUE, TRUE),
('ADMINISTRATOR', 'admin_tasks', 'tasks', 'FULL', TRUE, TRUE, TRUE, TRUE),
('ADMINISTRATOR', 'admin_audit', 'audit_logs', 'FULL', TRUE, TRUE, TRUE, TRUE);