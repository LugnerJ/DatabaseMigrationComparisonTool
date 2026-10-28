DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS time_tracking CASCADE;
DROP TABLE IF EXISTS performance_reviews CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0),
  manager_notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN DEFAULT TRUE,
  employment_type VARCHAR(50) NOT NULL,
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0),
  status VARCHAR(50) NOT NULL CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
  lead_employee_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assigned_date DATE NOT NULL,
  role_in_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5,2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE time_tracking (
  time_entry_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  entry_date DATE NOT NULL,
  hours_worked NUMERIC(5,2) NOT NULL CHECK (hours_worked > 0 AND hours_worked <= 24),
  description TEXT,
  billable BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
  review_date DATE NOT NULL,
  rating NUMERIC(3,2) NOT NULL CHECK (rating >= 1.0 AND rating <= 5.0),
  comments TEXT,
  goals TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  resource_type VARCHAR(100) NOT NULL,
  action VARCHAR(50) NOT NULL CHECK (action IN ('create', 'read', 'update', 'delete', 'execute')),
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_id)
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL,
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  assigned_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  user_permission_id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL,
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  granted_by VARCHAR(100),
  granted_date DATE NOT NULL,
  expires_at DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL,
  action VARCHAR(255) NOT NULL,
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values JSON,
  new_values JSON,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status VARCHAR(50) NOT NULL CHECK (status IN ('success', 'failure', 'pending')),
  error_message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_time_tracking_employee_id ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_project_id ON time_tracking(project_id);
CREATE INDEX idx_time_tracking_entry_date ON time_tracking(entry_date);
CREATE INDEX idx_performance_reviews_employee_id ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer_id ON performance_reviews(reviewer_id);
CREATE INDEX idx_audit_logs_username ON audit_logs(username);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_user, readonly_user, admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON time_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE ON performance_reviews TO app_user;
GRANT SELECT, INSERT, UPDATE ON roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE time_tracking_time_entry_id_seq TO app_user;
GRANT USAGE ON SEQUENCE performance_reviews_review_id_seq TO app_user;
GRANT USAGE ON SEQUENCE roles_role_id_seq TO app_user;
GRANT USAGE ON SEQUENCE permissions_permission_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_permissions_role_permission_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_roles_user_role_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_user_permission_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_id_seq TO app_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;
GRANT SELECT ON time_tracking TO readonly_user;
GRANT SELECT ON performance_reviews TO readonly_user;
GRANT SELECT ON roles TO readonly_user;
GRANT SELECT ON permissions TO readonly_user;
GRANT SELECT ON role_permissions TO readonly_user;
GRANT SELECT ON user_roles TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_tracking TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_permissions TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE project_assignments_assignment_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE time_tracking_time_entry_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE performance_reviews_review_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE roles_role_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE permissions_permission_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE role_permissions_role_permission_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE user_roles_user_role_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE user_permissions_user_permission_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_id_seq TO admin_user;

INSERT INTO roles (role_name, role_description, is_system_role) VALUES
('administrator', 'Full system access and management capabilities', TRUE),
('manager', 'Department and project management capabilities', FALSE),
('employee', 'Standard employee access to time tracking and reviews', FALSE),
('auditor', 'Read-only access to audit logs and reports', FALSE),
('contractor', 'Limited access for external contractors', FALSE);

INSERT INTO permissions (permission_name, resource_type, action, description) VALUES
('create_department', 'departments', 'create', 'Ability to create new departments'),
('read_department', 'departments', 'read', 'Ability to view department information'),
('update_department', 'departments', 'update', 'Ability to modify department information'),
('delete_department', 'departments', 'delete', 'Ability to delete departments'),
('create_employee', 'employees', 'create', 'Ability to create new employee records'),
('read_employee', 'employees', 'read', 'Ability to view employee information'),
('update_employee', 'employees', 'update', 'Ability to modify employee information'),
('delete_employee', 'employees', 'delete', 'Ability to delete employee records'),
('create_project', 'projects', 'create', 'Ability to create new projects'),
('read_project', 'projects', 'read', 'Ability to view project information'),
('update_project', 'projects', 'update', 'Ability to modify project information'),
('delete_project', 'projects', 'delete', 'Ability to delete projects'),
('track_time', 'time_tracking', 'create', 'Ability to create time tracking entries'),
('read_time_tracking', 'time_tracking', 'read', 'Ability to view time tracking data'),
('update_time_tracking', 'time_tracking', 'update', 'Ability to modify time tracking entries'),
('read_audit_logs', 'audit_logs', 'read', 'Ability to view audit logs'),
('manage_permissions', 'permissions', 'execute', 'Ability to manage user permissions'),
('manage_roles', 'roles', 'execute', 'Ability to manage system roles');

INSERT INTO role_permissions (role_id, permission_id) 
SELECT r.role_id, p.permission_id FROM roles r, permissions p 
WHERE r.role_name = 'administrator' AND p.permission_id IN (SELECT permission_id FROM permissions);

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'manager' AND p.permission_name IN ('read_department', 'read_employee', 'update_employee', 'create_project', 'read_project', 'update_project', 'read_time_tracking', 'track_time', 'read_audit_logs');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'employee' AND p.permission_name IN ('read_department', 'read_employee', 'read_project', 'track_time', 'read_time_tracking');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'auditor' AND p.permission_name IN ('read_audit_logs', 'read_department', 'read_employee', 'read_project', 'read_time_tracking');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id FROM roles r, permissions p
WHERE r.role_name = 'contractor' AND p.permission_name IN ('read_project', 'track_time', 'read_time_tracking');

INSERT INTO user_roles (username, role_id, assigned_date) 
SELECT 'admin_user', role_id, CURRENT_DATE FROM roles WHERE role_name = 'administrator';

INSERT INTO user_roles (username, role_id, assigned_date)
SELECT 'app_user', role_id, CURRENT_DATE FROM roles WHERE role_name = 'employee';

INSERT INTO user_roles (username, role_id, assigned_date)
SELECT 'readonly_user', role_id, CURRENT_DATE FROM roles WHERE role_name = 'auditor';