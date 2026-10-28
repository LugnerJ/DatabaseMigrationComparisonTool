DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(128) NOT NULL,
  last_name VARCHAR(128) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(255),
  salary NUMERIC(12, 2),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  date_of_birth DATE,
  address_line_1 VARCHAR(255),
  address_line_2 VARCHAR(255),
  city VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100)
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  project_lead_id INTEGER REFERENCES employees(employee_id),
  status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  priority_level INTEGER DEFAULT 1,
  estimated_hours NUMERIC(10, 2),
  actual_hours NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to INTEGER REFERENCES employees(employee_id),
  status VARCHAR(50) DEFAULT 'pending',
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  priority_level INTEGER DEFAULT 1,
  estimated_duration INTERVAL,
  completion_percentage INTEGER DEFAULT 0,
  parent_task_id INTEGER REFERENCES project_tasks(task_id)
);

CREATE TABLE task_comments (
  comment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
  commenter_id INTEGER NOT NULL REFERENCES employees(employee_id),
  comment_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_internal BOOLEAN DEFAULT FALSE,
  attachment_url VARCHAR(512)
);

CREATE TABLE role_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  assigned_by INTEGER REFERENCES employees(employee_id),
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(128),
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(128) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER,
  changed_by INTEGER REFERENCES employees(employee_id),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values JSON,
  new_values JSON,
  change_reason TEXT,
  ip_address VARCHAR(45)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email_address ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_project_lead_id ON projects(project_lead_id);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_task_comments_commenter_id ON task_comments(commenter_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_viewer;
DROP USER IF EXISTS app_editor;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_admin, app_viewer, app_editor;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_tasks TO app_editor;
GRANT SELECT ON audit_logs, role_assignments, user_permissions TO app_editor;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_editor;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_viewer;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin, app_editor, app_viewer;

INSERT INTO departments (department_name, department_code, description, budget_allocation) VALUES
('Engineering', 'ENG', 'Software and hardware engineering department', 500000.00),
('Human Resources', 'HR', 'Human resources and talent management', 200000.00),
('Finance', 'FIN', 'Financial planning and management', 300000.00);

INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, department_id, job_title, salary) VALUES
('John', 'Smith', 'john.smith@company.com', '+1-555-0101', '2020-01-15', 1, 'Senior Software Engineer', 120000.00),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '+1-555-0102', '2021-03-20', 2, 'HR Manager', 90000.00),
('Michael', 'Williams', 'michael.williams@company.com', '+1-555-0103', '2019-06-10', 3, 'Finance Director', 130000.00);

INSERT INTO user_permissions (role_name, resource_type, action_type, description) VALUES
('admin', 'all_resources', 'create', 'Administrators can create any resource'),
('admin', 'all_resources', 'read', 'Administrators can read any resource'),
('admin', 'all_resources', 'update', 'Administrators can update any resource'),
('admin', 'all_resources', 'delete', 'Administrators can delete any resource'),
('editor', 'projects', 'create', 'Editors can create projects'),
('editor', 'projects', 'read', 'Editors can read projects'),
('editor', 'projects', 'update', 'Editors can update projects'),
('editor', 'tasks', 'create', 'Editors can create tasks'),
('editor', 'tasks', 'read', 'Editors can read tasks'),
('editor', 'tasks', 'update', 'Editors can update tasks'),
('viewer', 'projects', 'read', 'Viewers can only read projects'),
('viewer', 'tasks', 'read', 'Viewers can only read tasks'),
('viewer', 'reports', 'read', 'Viewers can only read reports');

INSERT INTO role_assignments (employee_id, role_name, is_active) VALUES
(1, 'admin', TRUE),
(2, 'editor', TRUE),
(3, 'viewer', TRUE);

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT CREATE ON SCHEMA public TO app_admin;