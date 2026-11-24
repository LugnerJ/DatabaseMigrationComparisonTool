DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO readonly_user;
GRANT CONNECT ON DATABASE complex_migration_db TO admin_user;
CREATE SCHEMA IF NOT EXISTS public;
CREATE SCHEMA IF NOT EXISTS application;
CREATE SCHEMA IF NOT EXISTS audit_logs;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA application TO app_user;
GRANT USAGE ON SCHEMA audit_logs TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA application TO readonly_user;
GRANT USAGE ON SCHEMA audit_logs TO readonly_user;
GRANT ALL ON SCHEMA public TO admin_user;
GRANT ALL ON SCHEMA application TO admin_user;
GRANT ALL ON SCHEMA audit_logs TO admin_user;
DROP TABLE IF EXISTS application.user_roles;
DROP TABLE IF EXISTS application.role_permissions;
DROP TABLE IF EXISTS application.role_permissions;
DROP TABLE IF EXISTS application.project_team_members;
DROP TABLE IF EXISTS application.task_comments;
DROP TABLE IF EXISTS application.tasks;
DROP TABLE IF EXISTS application.time_tracking;
DROP TABLE IF EXISTS application.employee_details;
DROP TABLE IF EXISTS application.projects;
DROP TABLE IF EXISTS application.user_roles;
DROP TABLE IF EXISTS application.permissions;
DROP TABLE IF EXISTS application.roles;
DROP TABLE IF EXISTS application.departments;
DROP TABLE IF EXISTS application.users;
DROP TABLE IF EXISTS audit_logs.user_audit;
DROP TABLE IF EXISTS audit_logs.access_logs;
DROP TABLE IF EXISTS audit_logs.data_change_logs;
CREATE TABLE application.users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  phone_number VARCHAR(20),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login_at TIMESTAMP,
  account_status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE application.roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE
);
CREATE TABLE application.user_roles (
  user_role_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES application.users(user_id),
  role_id INTEGER NOT NULL REFERENCES application.roles(role_id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by INTEGER REFERENCES application.users(user_id),
  UNIQUE(user_id, role_id)
);
CREATE TABLE application.permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  resource_type VARCHAR(50),
  action_type VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application.role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES application.roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES application.permissions(permission_id),
  UNIQUE(role_id, permission_id)
);
CREATE TABLE application.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  department_code VARCHAR(20) UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2),
  manager_id INTEGER REFERENCES application.users(user_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application.employee_details (
  employee_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL UNIQUE REFERENCES application.users(user_id),
  employee_code VARCHAR(50) UNIQUE,
  department_id INTEGER REFERENCES application.departments(department_id),
  job_title VARCHAR(100),
  salary NUMERIC(12, 2),
  employment_type VARCHAR(50),
  hire_date DATE,
  termination_date DATE,
  manager_id INTEGER REFERENCES application.users(user_id),
  office_location VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(200) NOT NULL,
  project_description TEXT,
  project_code VARCHAR(50) UNIQUE,
  department_id INTEGER REFERENCES application.departments(department_id),
  project_manager_id INTEGER REFERENCES application.users(user_id),
  start_date DATE,
  end_date DATE,
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'planning',
  priority VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application.project_team_members (
  team_member_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES application.projects(project_id),
  user_id INTEGER NOT NULL REFERENCES application.users(user_id),
  role_in_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2),
  start_date DATE,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, user_id)
);
CREATE TABLE application.tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES application.projects(project_id),
  task_name VARCHAR(200) NOT NULL,
  task_description TEXT,
  assigned_to INTEGER REFERENCES application.users(user_id),
  created_by INTEGER NOT NULL REFERENCES application.users(user_id),
  status VARCHAR(50) DEFAULT 'todo',
  priority VARCHAR(20),
  due_date DATE,
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP
);
CREATE TABLE application.task_comments (
  comment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES application.tasks(task_id),
  user_id INTEGER NOT NULL REFERENCES application.users(user_id),
  comment_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application.time_tracking (
  time_entry_id SERIAL PRIMARY KEY,
  task_id INTEGER REFERENCES application.tasks(task_id),
  project_id INTEGER REFERENCES application.projects(project_id),
  user_id INTEGER NOT NULL REFERENCES application.users(user_id),
  entry_date DATE NOT NULL,
  hours_worked NUMERIC(8, 2) NOT NULL,
  description TEXT,
  billable BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs.user_audit (
  audit_id SERIAL PRIMARY KEY,
  user_id INTEGER,
  action_type VARCHAR(50),
  action_description TEXT,
  old_values TEXT,
  new_values TEXT,
  performed_by INTEGER,
  performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45)
);
CREATE TABLE audit_logs.access_logs (
  log_id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES application.users(user_id),
  action VARCHAR(100),
  resource_type VARCHAR(50),
  resource_id INTEGER,
  access_status VARCHAR(20),
  attempt_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45)
);
CREATE TABLE audit_logs.data_change_logs (
  change_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100),
  record_id INTEGER,
  change_type VARCHAR(20),
  changed_by INTEGER REFERENCES application.users(user_id),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  change_details TEXT
);
GRANT SELECT ON application.users TO readonly_user;
GRANT SELECT ON application.roles TO readonly_user;
GRANT SELECT ON application.user_roles TO readonly_user;
GRANT SELECT ON application.permissions TO readonly_user;
GRANT SELECT ON application.role_permissions TO readonly_user;
GRANT SELECT ON application.departments TO readonly_user;
GRANT SELECT ON application.employee_details TO readonly_user;
GRANT SELECT ON application.projects TO readonly_user;
GRANT SELECT ON application.project_team_members TO readonly_user;
GRANT SELECT ON application.tasks TO readonly_user;
GRANT SELECT ON application.task_comments TO readonly_user;
GRANT SELECT ON application.time_tracking TO readonly_user;
GRANT SELECT ON audit_logs.user_audit TO readonly_user;
GRANT SELECT ON audit_logs.access_logs TO readonly_user;
GRANT SELECT ON audit_logs.data_change_logs TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON application.users TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.user_roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.role_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.employee_details TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.project_team_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON application.time_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs.user_audit TO app_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs.access_logs TO app_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs.data_change_logs TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA application TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_logs TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA application TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA application TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA application TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_logs TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_logs TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_logs TO admin_user;
CREATE INDEX idx_users_username ON application.users(username);
CREATE INDEX idx_users_email ON application.users(email);
CREATE INDEX idx_users_is_active ON application.users(is_active);
CREATE INDEX idx_employee_details_user_id ON application.employee_details(user_id);
CREATE INDEX idx_employee_details_department_id ON application.employee_details(department_id);
CREATE INDEX idx_user_roles_user_id ON application.user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON application.user_roles(role_id);
CREATE INDEX idx_role_permissions_role_id ON application.role_permissions(role_id);
CREATE INDEX idx_projects_status ON application.projects(status);
CREATE INDEX idx_projects_department_id ON application.projects(department_id);
CREATE INDEX idx_tasks_status ON application.tasks(status);
CREATE INDEX idx_tasks_project_id ON application.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON application.tasks(assigned_to);
CREATE INDEX idx_time_tracking_user_id ON application.time_tracking(user_id);
CREATE INDEX idx_time_tracking_entry_date ON application.time_tracking(entry_date);
CREATE INDEX idx_access_logs_user_id ON audit_logs.access_logs(user_id);
CREATE INDEX idx_access_logs_attempt_at ON audit_logs.access_logs(attempt_at);
INSERT INTO application.roles (role_name, description, is_system_role) VALUES ('Administrator', 'Full system access with comprehensive permissions for all resources and operations', TRUE);
INSERT INTO application.roles (role_name, description, is_system_role) VALUES ('Manager', 'Project and team management with oversight capabilities for assigned team members', TRUE);
INSERT INTO application.roles (role_name, description, is_system_role) VALUES ('Developer', 'Development team member with task execution and project participation capabilities', TRUE);
INSERT INTO application.roles (role_name, description, is_system_role) VALUES ('Viewer', 'Read-only access to system information without modification privileges', TRUE);
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('create_user', 'Permission to create new user accounts with specified roles and departments', 'user', 'create');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('edit_user', 'Permission to modify user details including contact information and employment data', 'user', 'update');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('delete_user', 'Permission to delete or deactivate user accounts from the system', 'user', 'delete');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('view_user', 'Permission to view detailed user information and profile data', 'user', 'read');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('create_project', 'Permission to create new projects with budget allocations and timelines', 'project', 'create');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('edit_project', 'Permission to modify project details including scope and resource allocation', 'project', 'update');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('delete_project', 'Permission to archive or delete completed projects from the system', 'project', 'delete');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('view_project', 'Permission to access and view project details and team composition', 'project', 'read');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('create_task', 'Permission to create and assign new tasks to project team members', 'task', 'create');
INSERT INTO application.permissions (permission_name, description, resource_type, action_type) VALUES ('edit_task', 'Permission to update task status progress and reassign responsibilities', 'task', 'update');
INSERT INTO application.role_permissions (role_id, permission_id) SELECT r.role_id, p.permission_id FROM application.roles r, application.permissions p WHERE r.role_name = 'Administrator';
INSERT INTO application.role_permissions (role_id, permission_id) SELECT r.role_id, p.permission_id FROM application.roles r, application.permissions p WHERE r.role_name = 'Manager' AND p.resource_type IN ('project', 'task');
INSERT INTO application.role_permissions (role_id, permission_id) SELECT r.role_id, p.permission_id FROM application.roles r, application.permissions p WHERE r.role_name = 'Developer' AND p.permission_name IN ('view_project', 'view_user', 'create_task', 'edit_task');
INSERT INTO application.role_permissions (role_id, permission_id) SELECT r.role_id, p.permission_id FROM application.roles r, application.permissions p WHERE r.role_name = 'Viewer' AND p.action_type = 'read';