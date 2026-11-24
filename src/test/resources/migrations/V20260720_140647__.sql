DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_configurations;

CREATE TABLE system_configurations (
  id SERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(20) DEFAULT 'ACTIVE',
  department_id INTEGER NOT NULL REFERENCES departments(id),
  salary NUMERIC(12, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  project_name VARCHAR(150) NOT NULL UNIQUE,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'PLANNING',
  lead_employee_id INTEGER NOT NULL REFERENCES employees(id),
  department_id INTEGER NOT NULL REFERENCES departments(id),
  priority_level VARCHAR(20) DEFAULT 'MEDIUM',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  project_id INTEGER NOT NULL REFERENCES projects(id),
  assignment_start DATE NOT NULL,
  assignment_end DATE,
  role_on_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE tasks (
  id SERIAL PRIMARY KEY,
  task_title VARCHAR(200) NOT NULL,
  task_description TEXT,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  assigned_to INTEGER NOT NULL REFERENCES employees(id),
  created_by INTEGER NOT NULL REFERENCES employees(id),
  task_status VARCHAR(50) DEFAULT 'TODO',
  priority VARCHAR(20) DEFAULT 'NORMAL',
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
  id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(id),
  commented_by INTEGER NOT NULL REFERENCES employees(id),
  comment_text TEXT NOT NULL,
  is_internal BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  revoked_date DATE,
  assignment_reason TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100),
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, permission_name, resource_type)
);

CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  action_type VARCHAR(50) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  user_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_assignments, tasks, task_comments, role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON system_configurations TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments, employees, projects, project_assignments, tasks, task_comments, role_assignments, system_configurations TO app_readonly;

GRANT SELECT ON audit_logs TO app_admin, app_user;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_lead_employee_id ON projects(lead_employee_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_created_by ON tasks(created_by);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_task_comments_commented_by ON task_comments(commented_by);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);

INSERT INTO system_configurations (config_key, config_value, description) VALUES
('app.version', '1.0.0', 'Application version'),
('app.environment', 'production', 'Environment type'),
('max_project_budget', '1000000.00', 'Maximum allowed project budget'),
('default_task_priority', 'NORMAL', 'Default priority for new tasks'),
('audit_retention_days', '730', 'Number of days to retain audit logs');

INSERT INTO departments (name, description, budget_allocation) VALUES
('Engineering', 'Software development and infrastructure', 500000.00),
('Sales', 'Business development and customer relations', 300000.00),
('Operations', 'Business operations and support', 250000.00),
('Human Resources', 'Employee management and recruitment', 150000.00),
('Finance', 'Financial planning and accounting', 200000.00);

INSERT INTO user_permissions (role_name, permission_name, resource_type, can_create, can_read, can_update, can_delete) VALUES
('admin', 'manage_users', 'employees', TRUE, TRUE, TRUE, TRUE),
('admin', 'manage_projects', 'projects', TRUE, TRUE, TRUE, TRUE),
('admin', 'view_audit', 'audit_logs', FALSE, TRUE, FALSE, FALSE),
('manager', 'manage_team', 'employees', FALSE, TRUE, TRUE, FALSE),
('manager', 'create_tasks', 'tasks', TRUE, TRUE, TRUE, FALSE),
('developer', 'create_tasks', 'tasks', TRUE, TRUE, FALSE, FALSE),
('developer', 'view_projects', 'projects', FALSE, TRUE, FALSE, FALSE),
('viewer', 'view_all', 'projects', FALSE, TRUE, FALSE, FALSE),
('viewer', 'view_all', 'tasks', FALSE, TRUE, FALSE, FALSE);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, employment_status, department_id, salary) VALUES
('John', 'Thompson', 'john.thompson@company.com', '+1-555-0101', '2020-01-15', 'ACTIVE', 1, 95000.00),
('Sarah', 'Mitchell', 'sarah.mitchell@company.com', '+1-555-0102', '2019-03-22', 'ACTIVE', 2, 85000.00),
('Michael', 'Chen', 'michael.chen@company.com', '+1-555-0103', '2021-06-10', 'ACTIVE', 1, 92000.00),
('Emily', 'Rodriguez', 'emily.rodriguez@company.com', '+1-555-0104', '2020-09-05', 'ACTIVE', 3, 78000.00),
('Robert', 'Johnson', 'robert.johnson@company.com', '+1-555-0105', '2018-11-20', 'ACTIVE', 4, 88000.00);

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(id);