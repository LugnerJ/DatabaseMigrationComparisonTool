DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS task_comments CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  is_active BOOLEAN DEFAULT TRUE,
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
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'planning',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role VARCHAR(100),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE tasks (
  id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  assigned_to INTEGER NOT NULL REFERENCES employees(id),
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  priority VARCHAR(50) DEFAULT 'medium',
  status VARCHAR(50) DEFAULT 'open',
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
  id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(id),
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  comment_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  action VARCHAR(50),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, permission_name, resource_type)
);

CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(20) NOT NULL,
  affected_row_id INTEGER,
  changed_by VARCHAR(100),
  change_data TEXT,
  old_data TEXT,
  new_data TEXT,
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  affected_records_count INTEGER DEFAULT 1
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_task_comments_employee_id ON task_comments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation ON audit_logs(operation);
CREATE INDEX idx_audit_logs_change_timestamp ON audit_logs(change_timestamp);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_developer;
GRANT SELECT ON audit_logs TO app_developer;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_developer;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE ON SEQUENCES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE ON SEQUENCES TO app_developer;

INSERT INTO departments (name, description, is_active) VALUES
  ('Engineering', 'Software Development and Infrastructure', TRUE),
  ('Sales', 'Client Relations and Revenue Generation', TRUE),
  ('Operations', 'Business Process Management', TRUE),
  ('Marketing', 'Brand and Product Marketing', TRUE);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, is_active) VALUES
  ('John', 'Smith', 'john.smith@company.com', 1, '2022-01-15', 95000.00, TRUE),
  ('Sarah', 'Johnson', 'sarah.johnson@company.com', 1, '2021-06-20', 105000.00, TRUE),
  ('Michael', 'Chen', 'michael.chen@company.com', 2, '2023-03-10', 85000.00, TRUE),
  ('Emily', 'Davis', 'emily.davis@company.com', 3, '2020-11-05', 75000.00, TRUE);

INSERT INTO role_assignments (employee_id, role_name, is_active) VALUES
  (1, 'developer', TRUE),
  (2, 'senior_developer', TRUE),
  (3, 'sales_executive', TRUE),
  (4, 'operations_manager', TRUE);

INSERT INTO user_permissions (role_name, permission_name, resource_type, action) VALUES
  ('developer', 'view_projects', 'project', 'SELECT'),
  ('developer', 'create_tasks', 'task', 'INSERT'),
  ('developer', 'update_tasks', 'task', 'UPDATE'),
  ('senior_developer', 'manage_projects', 'project', 'ALL'),
  ('senior_developer', 'manage_team', 'employee', 'ALL'),
  ('sales_executive', 'view_sales_data', 'project', 'SELECT'),
  ('operations_manager', 'manage_operations', 'department', 'ALL');