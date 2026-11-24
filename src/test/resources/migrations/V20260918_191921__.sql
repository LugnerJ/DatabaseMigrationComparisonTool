DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS expense_items;
DROP TABLE IF EXISTS expense_reports;
DROP TABLE IF EXISTS time_tracking;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(id),
  position VARCHAR(100),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL,
  status VARCHAR(50) DEFAULT 'PLANNING',
  priority VARCHAR(20) DEFAULT 'MEDIUM',
  lead_employee_id INTEGER REFERENCES employees(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_title VARCHAR(100),
  allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE time_tracking (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  project_id INTEGER NOT NULL REFERENCES projects(id),
  work_date DATE NOT NULL,
  hours_worked NUMERIC(5, 2) NOT NULL,
  description TEXT,
  billable BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE expense_reports (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  project_id INTEGER REFERENCES projects(id),
  report_date DATE NOT NULL,
  total_amount NUMERIC(12, 2) DEFAULT 0.00,
  status VARCHAR(50) DEFAULT 'DRAFT',
  submitted_at TIMESTAMP,
  approved_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE expense_items (
  id SERIAL PRIMARY KEY,
  expense_report_id INTEGER NOT NULL REFERENCES expense_reports(id),
  category VARCHAR(100) NOT NULL,
  description TEXT NOT NULL,
  amount NUMERIC(10, 2) NOT NULL,
  currency VARCHAR(3) DEFAULT 'USD',
  receipt_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  is_system_role BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  id SERIAL PRIMARY KEY,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100),
  action VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
  id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(id),
  permission_id INTEGER NOT NULL REFERENCES permissions(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_id)
);

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  employee_id INTEGER REFERENCES employees(id),
  password_hash VARCHAR(255),
  is_active BOOLEAN DEFAULT true,
  last_login TIMESTAMP,
  login_attempts INTEGER DEFAULT 0,
  locked_until TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  role_id INTEGER NOT NULL REFERENCES roles(id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),
  action VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) DEFAULT 'SUCCESS'
);

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(id);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_lead_employee_id ON projects(lead_employee_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_time_tracking_employee_id ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_project_id ON time_tracking(project_id);
CREATE INDEX idx_time_tracking_work_date ON time_tracking(work_date);
CREATE INDEX idx_expense_reports_employee_id ON expense_reports(employee_id);
CREATE INDEX idx_expense_reports_status ON expense_reports(status);
CREATE INDEX idx_expense_items_expense_report_id ON expense_items(expense_report_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON time_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE ON expense_reports TO app_user;
GRANT SELECT, INSERT, UPDATE ON expense_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_user;
GRANT SELECT ON audit_logs TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON time_tracking TO app_readonly;
GRANT SELECT ON expense_reports TO app_readonly;
GRANT SELECT ON expense_items TO app_readonly;
GRANT SELECT ON users TO app_readonly;
GRANT SELECT ON roles TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON role_permissions TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

INSERT INTO roles (role_name, description, is_system_role) VALUES
('SYSTEM_ADMIN', 'System administrator with full access to all resources and modules', true),
('DEPARTMENT_MANAGER', 'Department manager with supervisory access to department operations', false),
('PROJECT_LEAD', 'Project lead with project-specific permissions and team oversight', false),
('EMPLOYEE', 'Standard employee with basic access to work-related features', false),
('AUDITOR', 'Auditor with read-only access to audit logs and compliance tracking', false),
('FINANCE_OFFICER', 'Finance officer with access to expense and budget data management', false);

INSERT INTO permissions (permission_name, permission_description, resource_type, action) VALUES
('CREATE_DEPARTMENT', 'Permission to create new departments and organizational units', 'DEPARTMENT', 'CREATE'),
('READ_DEPARTMENT', 'Permission to read department information and details', 'DEPARTMENT', 'READ'),
('UPDATE_DEPARTMENT', 'Permission to update department information and metadata', 'DEPARTMENT', 'UPDATE'),
('DELETE_DEPARTMENT', 'Permission to delete departments and associated records', 'DEPARTMENT', 'DELETE'),
('CREATE_PROJECT', 'Permission to create new projects and initiatives', 'PROJECT', 'CREATE'),
('READ_PROJECT', 'Permission to read project information and specifications', 'PROJECT', 'READ'),
('UPDATE_PROJECT', 'Permission to update project information and details', 'PROJECT', 'UPDATE'),
('DELETE_PROJECT', 'Permission to delete projects and associated data', 'PROJECT', 'DELETE'),
('CREATE_EMPLOYEE', 'Permission to create new employee records and profiles', 'EMPLOYEE', 'CREATE'),
('READ_EMPLOYEE', 'Permission to read employee information and personal details', 'EMPLOYEE', 'READ'),
('UPDATE_EMPLOYEE', 'Permission to update employee information and records', 'EMPLOYEE', 'UPDATE'),
('DELETE_EMPLOYEE', 'Permission to delete employee records and associated data', 'EMPLOYEE', 'DELETE'),
('READ_AUDIT_LOG', 'Permission to read audit logs and compliance tracking information', 'AUDIT_LOG', 'READ'),
('MANAGE_PERMISSIONS', 'Permission to manage user permissions and role assignments', 'PERMISSION', 'MANAGE'),
('SUBMIT_EXPENSE', 'Permission to submit expense reports and reimbursement requests', 'EXPENSE', 'SUBMIT'),
('APPROVE_EXPENSE', 'Permission to approve expense reports and authorize payments', 'EXPENSE', 'APPROVE'),
('TRACK_TIME', 'Permission to track work hours and billable time entries', 'TIME_TRACKING', 'CREATE');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.role_name = 'SYSTEM_ADMIN' AND p.permission_name IN (
  'CREATE_DEPARTMENT', 'READ_DEPARTMENT', 'UPDATE_DEPARTMENT', 'DELETE_DEPARTMENT',
  'CREATE_PROJECT', 'READ_PROJECT', 'UPDATE_PROJECT', 'DELETE_PROJECT',
  'CREATE_EMPLOYEE', 'READ_EMPLOYEE', 'UPDATE_EMPLOYEE', 'DELETE_EMPLOYEE',
  'READ_AUDIT_LOG', 'MANAGE_PERMISSIONS', 'SUBMIT_EXPENSE', 'APPROVE_EXPENSE', 'TRACK_TIME'
);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.role_name = 'EMPLOYEE' AND p.permission_name IN (
  'READ_DEPARTMENT', 'READ_PROJECT', 'READ_EMPLOYEE', 'SUBMIT_EXPENSE', 'TRACK_TIME'
);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.role_name = 'PROJECT_LEAD' AND p.permission_name IN (
  'READ_DEPARTMENT', 'READ_PROJECT', 'UPDATE_PROJECT', 'READ_EMPLOYEE',
  'SUBMIT_EXPENSE', 'APPROVE_EXPENSE', 'TRACK_TIME'
);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.role_name = 'AUDITOR' AND p.permission_name = 'READ_AUDIT_LOG';

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.role_name = 'FINANCE_OFFICER' AND p.permission_name IN (
  'READ_EMPLOYEE', 'READ_PROJECT', 'SUBMIT_EXPENSE', 'APPROVE_EXPENSE'
);