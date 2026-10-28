DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS task_categories CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS task_comments CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  budget_allocation NUMERIC(15, 2),
  is_active BOOLEAN DEFAULT true
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  employee_name VARCHAR(255) NOT NULL,
  employee_email VARCHAR(255) NOT NULL UNIQUE,
  employee_phone VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  position_title VARCHAR(100),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  status VARCHAR(50) CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE task_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL UNIQUE,
  category_description TEXT,
  color_code VARCHAR(7),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  category_id INTEGER REFERENCES task_categories(category_id),
  assigned_to INTEGER REFERENCES employees(employee_id),
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  priority VARCHAR(20) CHECK (priority IN ('low', 'medium', 'high', 'critical')),
  status VARCHAR(50) CHECK (status IN ('not_started', 'in_progress', 'in_review', 'completed', 'blocked')),
  due_date DATE,
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
  comment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(task_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  comment_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_internal BOOLEAN DEFAULT false
);

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(50),
  action_type VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, role_id)
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(employee_id),
  action_type VARCHAR(50),
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(employee_email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_tasks_priority ON tasks(priority);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_task_comments_employee_id ON task_comments(employee_id);
CREATE INDEX idx_user_roles_employee_id ON user_roles(employee_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_audit_logs_employee_id ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE project_assignments_assignment_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE task_categories_category_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE tasks_task_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE task_comments_comment_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE roles_role_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE permissions_permission_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE user_roles_user_role_id_seq TO app_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readonly;

INSERT INTO task_categories (category_name, category_description, color_code) VALUES 
  ('Bug Fix', 'Tasks related to identifying and fixing software bugs', '#FF6B6B'),
  ('Feature Development', 'Tasks for developing new features', '#4ECDC4'),
  ('Documentation', 'Tasks for writing and updating documentation', '#45B7D1'),
  ('Testing', 'Quality assurance and testing tasks', '#96CEB4'),
  ('Infrastructure', 'DevOps and infrastructure related tasks', '#FFEAA7');

INSERT INTO roles (role_name, role_description) VALUES
  ('Administrator', 'Full system access with ability to manage all resources and users'),
  ('Project Manager', 'Ability to create and manage projects, assign tasks, and view reports'),
  ('Developer', 'Ability to create tasks, update task status, and add comments'),
  ('Analyst', 'Ability to view projects and tasks, create analysis reports'),
  ('Viewer', 'Read-only access to view projects and tasks');

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES
  ('create_project', 'Permission to create new projects', 'projects', 'create'),
  ('edit_project', 'Permission to edit existing projects', 'projects', 'update'),
  ('delete_project', 'Permission to delete projects', 'projects', 'delete'),
  ('view_project', 'Permission to view project details', 'projects', 'read'),
  ('create_task', 'Permission to create new tasks', 'tasks', 'create'),
  ('edit_task', 'Permission to edit existing tasks', 'tasks', 'update'),
  ('delete_task', 'Permission to delete tasks', 'tasks', 'delete'),
  ('view_task', 'Permission to view task details', 'tasks', 'read'),
  ('manage_employees', 'Permission to manage employee records', 'employees', 'manage'),
  ('manage_roles', 'Permission to manage roles and permissions', 'roles', 'manage'),
  ('view_audit_logs', 'Permission to view audit logs', 'audit_logs', 'read'),
  ('manage_departments', 'Permission to manage departments', 'departments', 'manage');

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE project_assignments OWNER TO app_admin;
ALTER TABLE task_categories OWNER TO app_admin;
ALTER TABLE tasks OWNER TO app_admin;
ALTER TABLE task_comments OWNER TO app_admin;
ALTER TABLE roles OWNER TO app_admin;
ALTER TABLE permissions OWNER TO app_admin;
ALTER TABLE user_roles OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;