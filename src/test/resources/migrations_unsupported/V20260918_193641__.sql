DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE app_readonly WITH NOINHERIT;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) CHECK (budget_allocation >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  department_id INTEGER REFERENCES departments(department_id),
  salary NUMERIC(12, 2) CHECK (salary > 0),
  hire_date DATE NOT NULL,
  status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) CHECK (budget >= 0),
  status VARCHAR(50) DEFAULT 'planning',
  priority VARCHAR(20) DEFAULT 'medium',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  description TEXT,
  due_date DATE,
  priority VARCHAR(20) DEFAULT 'medium',
  status VARCHAR(50) DEFAULT 'pending',
  estimated_hours NUMERIC(8, 2) CHECK (estimated_hours > 0),
  actual_hours NUMERIC(8, 2) CHECK (actual_hours >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
  assignment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completion_date TIMESTAMP,
  notes TEXT,
  UNIQUE(task_id, employee_id)
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  assigned_by INTEGER REFERENCES employees(employee_id),
  UNIQUE(employee_id, role_name)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  UNIQUE(role_name, resource_type, action_type)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES employees(employee_id),
  action VARCHAR(255) NOT NULL,
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50) DEFAULT 'success'
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_status ON employees(status);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_status ON project_tasks(status);
CREATE INDEX idx_task_assignments_task ON task_assignments(task_id);
CREATE INDEX idx_task_assignments_employee ON task_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;
GRANT SELECT ON task_assignments TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT ON audit_logs TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT ALL PRIVILEGES ON DATABASE postgres TO app_admin;
GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

INSERT INTO departments (department_name, description, budget_allocation) VALUES
  ('Engineering', 'Software and infrastructure development', 500000.00),
  ('Human Resources', 'HR and recruitment operations', 150000.00),
  ('Sales', 'Sales and business development', 300000.00),
  ('Marketing', 'Marketing and communications', 200000.00),
  ('Finance', 'Financial operations and reporting', 250000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, department_id, salary, hire_date, status) VALUES
  ('John', 'Smith', 'john.smith@company.com', '555-0101', 1, 95000.00, '2022-03-15', 'active'),
  ('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-0102', 1, 105000.00, '2021-06-20', 'active'),
  ('Michael', 'Brown', 'michael.brown@company.com', '555-0103', 2, 75000.00, '2023-01-10', 'active'),
  ('Emily', 'Davis', 'emily.davis@company.com', '555-0104', 3, 85000.00, '2022-09-05', 'active'),
  ('Robert', 'Wilson', 'robert.wilson@company.com', '555-0105', 4, 70000.00, '2023-04-18', 'active');

INSERT INTO projects (project_name, description, department_id, start_date, end_date, budget, status, priority) VALUES
  ('Platform Modernization', 'Upgrade legacy systems to modern architecture', 1, '2024-01-15', '2024-12-31', 500000.00, 'in_progress', 'high'),
  ('Market Expansion', 'Expand market presence in new regions', 3, '2024-02-01', '2024-11-30', 300000.00, 'planning', 'medium'),
  ('Brand Refresh', 'Complete marketing and brand redesign', 4, '2024-03-01', '2024-09-30', 150000.00, 'in_progress', 'high');

INSERT INTO project_tasks (project_id, task_name, description, due_date, priority, status, estimated_hours, actual_hours) VALUES
  (1, 'Database migration', 'Migrate data to new database system', '2024-06-30', 'high', 'in_progress', 160.00, 45.00),
  (1, 'API redesign', 'Redesign REST API for better performance', '2024-07-31', 'high', 'pending', 240.00, 0.00),
  (2, 'Market research', 'Conduct market research for new regions', '2024-04-30', 'medium', 'completed', 80.00, 78.50),
  (3, 'Design mockups', 'Create visual design mockups', '2024-05-15', 'high', 'in_progress', 120.00, 95.00);

INSERT INTO task_assignments (task_id, employee_id, assigned_date, completion_date, notes) VALUES
  (1, 1, CURRENT_TIMESTAMP, NULL, 'Primary database engineer'),
  (1, 2, CURRENT_TIMESTAMP, NULL, 'Database specialist support'),
  (2, 2, CURRENT_TIMESTAMP, NULL, 'API architecture lead'),
  (3, 4, CURRENT_TIMESTAMP, '2024-04-28', 'Completed market analysis'),
  (4, 5, CURRENT_TIMESTAMP, NULL, 'Lead designer');

INSERT INTO role_assignments (employee_id, role_name, assigned_date, assigned_by) VALUES
  (1, 'Senior Developer', CURRENT_TIMESTAMP, NULL),
  (2, 'Engineering Lead', CURRENT_TIMESTAMP, NULL),
  (3, 'HR Manager', CURRENT_TIMESTAMP, NULL),
  (4, 'Sales Executive', CURRENT_TIMESTAMP, NULL),
  (5, 'Marketing Manager', CURRENT_TIMESTAMP, NULL);

INSERT INTO user_permissions (role_name, resource_type, action_type, granted_date, expires_at) VALUES
  ('Senior Developer', 'projects', 'read', CURRENT_TIMESTAMP, NULL),
  ('Senior Developer', 'tasks', 'read', CURRENT_TIMESTAMP, NULL),
  ('Senior Developer', 'tasks', 'write', CURRENT_TIMESTAMP, NULL),
  ('Engineering Lead', 'projects', 'read', CURRENT_TIMESTAMP, NULL),
  ('Engineering Lead', 'projects', 'write', CURRENT_TIMESTAMP, NULL),
  ('Engineering Lead', 'tasks', 'read', CURRENT_TIMESTAMP, NULL),
  ('Engineering Lead', 'tasks', 'write', CURRENT_TIMESTAMP, NULL),
  ('HR Manager', 'employees', 'read', CURRENT_TIMESTAMP, NULL),
  ('HR Manager', 'employees', 'write', CURRENT_TIMESTAMP, NULL),
  ('Sales Executive', 'projects', 'read', CURRENT_TIMESTAMP, NULL),
  ('Marketing Manager', 'projects', 'read', CURRENT_TIMESTAMP, NULL),
  ('Marketing Manager', 'projects', 'write', CURRENT_TIMESTAMP, NULL);