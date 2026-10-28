DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS task_history CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) CHECK(salary > 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'active',
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  description TEXT,
  assigned_to INTEGER REFERENCES employees(employee_id),
  status VARCHAR(50) DEFAULT 'pending',
  priority VARCHAR(20) DEFAULT 'medium',
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_title VARCHAR(100),
  assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  end_date TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE task_history (
  history_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(task_id),
  previous_status VARCHAR(50),
  new_status VARCHAR(50),
  changed_by INTEGER REFERENCES employees(employee_id),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  change_reason TEXT
);

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  resource_type VARCHAR(50),
  action VARCHAR(50),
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
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(10) NOT NULL,
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  changed_by VARCHAR(100),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_task_history_task ON task_history(task_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_user_roles_employee ON user_roles(employee_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO roles (role_name, description) VALUES
  ('Administrator', 'Full access to all system resources'),
  ('Manager', 'Access to manage projects and team members'),
  ('Team Lead', 'Access to manage tasks and team assignments'),
  ('Developer', 'Access to view and update assigned tasks'),
  ('Viewer', 'Read-only access to projects and tasks');

INSERT INTO permissions (permission_name, description, resource_type, action) VALUES
  ('view_projects', 'Can view project information', 'projects', 'read'),
  ('create_projects', 'Can create new projects', 'projects', 'create'),
  ('edit_projects', 'Can edit project information', 'projects', 'update'),
  ('delete_projects', 'Can delete projects', 'projects', 'delete'),
  ('view_tasks', 'Can view task information', 'tasks', 'read'),
  ('create_tasks', 'Can create new tasks', 'tasks', 'create'),
  ('edit_tasks', 'Can edit task information', 'tasks', 'update'),
  ('delete_tasks', 'Can delete tasks', 'tasks', 'delete'),
  ('view_employees', 'Can view employee information', 'employees', 'read'),
  ('manage_employees', 'Can manage employee information', 'employees', 'update'),
  ('view_reports', 'Can view audit logs and reports', 'audit', 'read'),
  ('manage_permissions', 'Can manage user roles and permissions', 'roles', 'update');

INSERT INTO departments (department_name, description) VALUES
  ('Engineering', 'Software development and infrastructure'),
  ('Product Management', 'Product strategy and roadmap'),
  ('Quality Assurance', 'Testing and quality assurance'),
  ('Human Resources', 'HR and recruitment');

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;