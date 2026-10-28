DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employee_profiles CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
  profile_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL UNIQUE,
  department_id INTEGER NOT NULL,
  job_title VARCHAR(150),
  employee_code VARCHAR(50) NOT NULL UNIQUE,
  hire_date DATE,
  salary_grade VARCHAR(10),
  manager_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_profile_user FOREIGN KEY (user_id) REFERENCES users(user_id),
  CONSTRAINT fk_profile_department FOREIGN KEY (department_id) REFERENCES departments(department_id),
  CONSTRAINT fk_profile_manager FOREIGN KEY (manager_id) REFERENCES users(user_id)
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
  permission_description TEXT,
  permission_category VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL,
  permission_id INTEGER NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_role_perm_role FOREIGN KEY (role_id) REFERENCES roles(role_id),
  CONSTRAINT fk_role_perm_permission FOREIGN KEY (permission_id) REFERENCES permissions(permission_id),
  CONSTRAINT uk_role_permission UNIQUE (role_id, permission_id)
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  role_id INTEGER NOT NULL,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by INTEGER,
  CONSTRAINT fk_user_role_user FOREIGN KEY (user_id) REFERENCES users(user_id),
  CONSTRAINT fk_user_role_role FOREIGN KEY (role_id) REFERENCES roles(role_id),
  CONSTRAINT fk_user_role_assigned_by FOREIGN KEY (assigned_by) REFERENCES users(user_id),
  CONSTRAINT uk_user_role UNIQUE (user_id, role_id)
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_code VARCHAR(50) NOT NULL UNIQUE,
  project_description TEXT,
  department_id INTEGER NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(50) DEFAULT 'ACTIVE',
  budget NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_project_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  project_id INTEGER NOT NULL,
  role_in_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  unassigned_at TIMESTAMP,
  CONSTRAINT fk_assignment_user FOREIGN KEY (user_id) REFERENCES users(user_id),
  CONSTRAINT fk_assignment_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
  CONSTRAINT uk_user_project UNIQUE (user_id, project_id)
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  user_id INTEGER,
  table_name VARCHAR(100),
  operation VARCHAR(10),
  old_values JSON,
  new_values JSON,
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_employee_profiles_user_id ON employee_profiles(user_id);
CREATE INDEX idx_employee_profiles_department_id ON employee_profiles(department_id);
CREATE INDEX idx_employee_profiles_manager_id ON employee_profiles(manager_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_change_timestamp ON audit_logs(change_timestamp);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL FUNCTIONS IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON users, employee_profiles, departments, projects, project_assignments, roles, permissions, user_roles, role_permissions TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON users, employee_profiles, departments, projects, project_assignments, roles, permissions, user_roles, role_permissions, audit_logs TO app_readonly;

INSERT INTO departments (department_name, department_code, description) VALUES ('Engineering', 'ENG', 'Software Engineering Department');
INSERT INTO departments (department_name, department_code, description) VALUES ('Human Resources', 'HR', 'Human Resources Department');
INSERT INTO departments (department_name, department_code, description) VALUES ('Finance', 'FIN', 'Finance Department');
INSERT INTO departments (department_name, department_code, description) VALUES ('Operations', 'OPS', 'Operations Department');

INSERT INTO roles (role_name, role_description, is_system_role) VALUES ('Administrator', 'Full system access', TRUE);
INSERT INTO roles (role_name, role_description, is_system_role) VALUES ('Manager', 'Department manager access', FALSE);
INSERT INTO roles (role_name, role_description, is_system_role) VALUES ('Employee', 'Standard employee access', FALSE);
INSERT INTO roles (role_name, role_description, is_system_role) VALUES ('Viewer', 'Read-only access', FALSE);

INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('user.create', 'Create new users', 'user_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('user.read', 'View user information', 'user_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('user.update', 'Update user information', 'user_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('user.delete', 'Delete users', 'user_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('project.create', 'Create new projects', 'project_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('project.read', 'View project information', 'project_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('project.update', 'Update project information', 'project_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('project.delete', 'Delete projects', 'project_management');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('audit.read', 'View audit logs', 'audit');
INSERT INTO permissions (permission_name, permission_description, permission_category) VALUES ('report.generate', 'Generate reports', 'reporting');

INSERT INTO role_permissions (role_id, permission_id) SELECT 1, permission_id FROM permissions WHERE permission_name IN ('user.create', 'user.read', 'user.update', 'user.delete', 'project.create', 'project.read', 'project.update', 'project.delete', 'audit.read', 'report.generate');
INSERT INTO role_permissions (role_id, permission_id) SELECT 2, permission_id FROM permissions WHERE permission_name IN ('user.read', 'project.read', 'project.update', 'report.generate');
INSERT INTO role_permissions (role_id, permission_id) SELECT 3, permission_id FROM permissions WHERE permission_name IN ('user.read', 'project.read');
INSERT INTO role_permissions (role_id, permission_id) SELECT 4, permission_id FROM permissions WHERE permission_name IN ('user.read', 'project.read');