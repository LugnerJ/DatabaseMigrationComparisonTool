DROP DATABASE IF EXISTS enterprise_system;
CREATE DATABASE enterprise_system;

CREATE SCHEMA IF NOT EXISTS auth_schema;
CREATE SCHEMA IF NOT EXISTS business_schema;
CREATE SCHEMA IF NOT EXISTS audit_schema;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE auth_schema.users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(512) NOT NULL,
  first_name VARCHAR(128),
  last_name VARCHAR(128),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP
);

CREATE TABLE auth_schema.roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE auth_schema.user_roles (
  user_role_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES auth_schema.users(user_id),
  role_id INTEGER NOT NULL REFERENCES auth_schema.roles(role_id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, role_id)
);

CREATE TABLE auth_schema.permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_code VARCHAR(128) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_name VARCHAR(128),
  action_type VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE auth_schema.role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES auth_schema.roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES auth_schema.permissions(permission_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_id)
);

CREATE TABLE business_schema.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  manager_id INTEGER REFERENCES auth_schema.users(user_id),
  budget_allocation NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_schema.employees (
  employee_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL UNIQUE REFERENCES auth_schema.users(user_id),
  department_id INTEGER NOT NULL REFERENCES business_schema.departments(department_id),
  employee_code VARCHAR(50) NOT NULL UNIQUE,
  job_title VARCHAR(255),
  hire_date DATE,
  salary NUMERIC(12, 2),
  employment_type VARCHAR(50),
  is_manager BOOLEAN DEFAULT false,
  supervisor_id INTEGER REFERENCES business_schema.employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_schema.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES business_schema.departments(department_id),
  project_lead_id INTEGER NOT NULL REFERENCES business_schema.employees(employee_id),
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(50) DEFAULT 'active',
  budget NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_schema.tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES business_schema.projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to INTEGER NOT NULL REFERENCES business_schema.employees(employee_id),
  assigned_by INTEGER NOT NULL REFERENCES business_schema.employees(employee_id),
  status VARCHAR(50) DEFAULT 'pending',
  priority VARCHAR(20) DEFAULT 'medium',
  due_date DATE,
  completion_date DATE,
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_schema.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES auth_schema.users(user_id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(128) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  operation_status VARCHAR(20) DEFAULT 'success'
);

CREATE TABLE audit_schema.security_events (
  event_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES auth_schema.users(user_id),
  event_type VARCHAR(100) NOT NULL,
  event_description TEXT,
  severity_level VARCHAR(20),
  source_ip VARCHAR(45),
  event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  resolved_at TIMESTAMP,
  resolution_notes TEXT
);

CREATE TABLE audit_schema.change_history (
  change_id BIGSERIAL PRIMARY KEY,
  entity_type VARCHAR(128) NOT NULL,
  entity_id INTEGER NOT NULL,
  change_type VARCHAR(50),
  changed_by INTEGER REFERENCES auth_schema.users(user_id),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  details TEXT,
  version_number INTEGER DEFAULT 1
);

CREATE INDEX idx_users_email ON auth_schema.users(email);
CREATE INDEX idx_users_username ON auth_schema.users(username);
CREATE INDEX idx_users_is_active ON auth_schema.users(is_active);
CREATE INDEX idx_user_roles_user_id ON auth_schema.user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON auth_schema.user_roles(role_id);
CREATE INDEX idx_role_permissions_role_id ON auth_schema.role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON auth_schema.role_permissions(permission_id);
CREATE INDEX idx_employees_department_id ON business_schema.employees(department_id);
CREATE INDEX idx_employees_user_id ON business_schema.employees(user_id);
CREATE INDEX idx_projects_department_id ON business_schema.projects(department_id);
CREATE INDEX idx_projects_status ON business_schema.projects(status);
CREATE INDEX idx_tasks_project_id ON business_schema.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON business_schema.tasks(assigned_to);
CREATE INDEX idx_tasks_status ON business_schema.tasks(status);
CREATE INDEX idx_tasks_due_date ON business_schema.tasks(due_date);
CREATE INDEX idx_audit_logs_user_id ON audit_schema.audit_logs(user_id);
CREATE INDEX idx_audit_logs_table_name ON audit_schema.audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_schema.audit_logs(audit_timestamp);
CREATE INDEX idx_security_events_user_id ON audit_schema.security_events(user_id);
CREATE INDEX idx_security_events_timestamp ON audit_schema.security_events(event_timestamp);
CREATE INDEX idx_change_history_entity ON audit_schema.change_history(entity_type, entity_id);

GRANT USAGE ON SCHEMA auth_schema TO app_admin;
GRANT USAGE ON SCHEMA auth_schema TO app_user;
GRANT USAGE ON SCHEMA business_schema TO app_admin;
GRANT USAGE ON SCHEMA business_schema TO app_user;
GRANT USAGE ON SCHEMA audit_schema TO audit_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA auth_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_schema TO audit_user;

GRANT SELECT, INSERT, UPDATE ON auth_schema.users TO app_user;
GRANT SELECT, INSERT, UPDATE ON auth_schema.user_roles TO app_user;
GRANT SELECT ON auth_schema.roles TO app_user;
GRANT SELECT ON auth_schema.permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.tasks TO app_user;
GRANT SELECT ON business_schema.departments TO app_user;

GRANT SELECT ON audit_schema.audit_logs TO app_user;
GRANT SELECT ON audit_schema.security_events TO app_user;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA auth_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA audit_schema TO audit_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA auth_schema TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA business_schema TO app_user;

INSERT INTO auth_schema.roles (role_name, description) VALUES 
('administrator', 'Full system access and administrative privileges'),
('manager', 'Department and project management capabilities'),
('employee', 'Standard employee access to assigned tasks and projects'),
('auditor', 'Read-only access to audit logs and security events');

INSERT INTO auth_schema.permissions (permission_code, permission_description, resource_name, action_type) VALUES
('user_create', 'Permission to create new user accounts', 'users', 'CREATE'),
('user_read', 'Permission to view user information', 'users', 'READ'),
('user_update', 'Permission to update user information', 'users', 'UPDATE'),
('user_delete', 'Permission to delete user accounts', 'users', 'DELETE'),
('project_create', 'Permission to create new projects', 'projects', 'CREATE'),
('project_read', 'Permission to view project details', 'projects', 'READ'),
('project_update', 'Permission to update project information', 'projects', 'UPDATE'),
('project_delete', 'Permission to delete projects', 'projects', 'DELETE'),
('task_create', 'Permission to create new tasks', 'tasks', 'CREATE'),
('task_read', 'Permission to view task details', 'tasks', 'READ'),
('task_update', 'Permission to update task information', 'tasks', 'UPDATE'),
('task_delete', 'Permission to delete tasks', 'tasks', 'DELETE'),
('audit_read', 'Permission to view audit logs', 'audit_logs', 'READ'),
('security_event_read', 'Permission to view security events', 'security_events', 'READ');

INSERT INTO auth_schema.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id 
FROM auth_schema.roles r, auth_schema.permissions p
WHERE r.role_name = 'administrator' AND p.permission_code IN ('user_create', 'user_read', 'user_update', 'user_delete', 'project_create', 'project_read', 'project_update', 'project_delete', 'task_create', 'task_read', 'task_update', 'task_delete', 'audit_read', 'security_event_read');

INSERT INTO auth_schema.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id 
FROM auth_schema.roles r, auth_schema.permissions p
WHERE r.role_name = 'manager' AND p.permission_code IN ('user_read', 'project_create', 'project_read', 'project_update', 'task_create', 'task_read', 'task_update', 'audit_read');

INSERT INTO auth_schema.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id 
FROM auth_schema.roles r, auth_schema.permissions p
WHERE r.role_name = 'employee' AND p.permission_code IN ('user_read', 'project_read', 'task_read', 'task_update');

INSERT INTO auth_schema.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id 
FROM auth_schema.roles r, auth_schema.permissions p
WHERE r.role_name = 'auditor' AND p.permission_code IN ('audit_read', 'security_event_read', 'user_read', 'project_read', 'task_read');

ALTER TABLE business_schema.employees ADD CONSTRAINT fk_employees_supervisor FOREIGN KEY (supervisor_id) REFERENCES business_schema.employees(employee_id);