DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employee_data CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_lead;
DROP SCHEMA IF EXISTS analytics CASCADE;
DROP SCHEMA IF EXISTS operations CASCADE;

CREATE SCHEMA analytics;
CREATE SCHEMA operations;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_code VARCHAR(50) NOT NULL UNIQUE,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  budget NUMERIC(15,2) NOT NULL,
  status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT budget_positive CHECK (budget > 0)
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocated NUMERIC(15,2) NOT NULL,
  manager_name VARCHAR(255),
  location VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT dept_budget_positive CHECK (budget_allocated > 0)
);

CREATE TABLE employee_data (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  salary NUMERIC(12,2) NOT NULL,
  position_title VARCHAR(255),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT salary_positive CHECK (salary > 0),
  CONSTRAINT valid_email CHECK (email LIKE '%@%.%')
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to INTEGER REFERENCES employee_data(employee_id),
  priority VARCHAR(50) DEFAULT 'MEDIUM',
  status VARCHAR(50) DEFAULT 'TODO',
  start_date DATE NOT NULL,
  due_date DATE NOT NULL,
  completion_percentage NUMERIC(5,2) DEFAULT 0,
  estimated_hours NUMERIC(8,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT completion_range CHECK (completion_percentage >= 0 AND completion_percentage <= 100),
  CONSTRAINT estimated_hours_positive CHECK (estimated_hours > 0)
);

CREATE TABLE role_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_data(employee_id) ON DELETE CASCADE,
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  revoked_date DATE,
  is_current BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT role_dates_valid CHECK (revoked_date IS NULL OR revoked_date > assigned_date)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  permission_level VARCHAR(50) NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  is_active BOOLEAN DEFAULT true,
  CONSTRAINT valid_permission_level CHECK (permission_level IN ('READ', 'WRITE', 'DELETE', 'EXECUTE', 'ADMIN'))
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  CONSTRAINT valid_action_type CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT', 'ADMIN'))
);

CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_created_at ON projects(created_at DESC);
CREATE INDEX idx_employee_department ON employee_data(department_id);
CREATE INDEX idx_employee_email ON employee_data(email);
CREATE INDEX idx_employee_is_active ON employee_data(is_active);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_current ON role_assignments(is_current);
CREATE INDEX idx_permissions_user ON user_permissions(user_name);
CREATE INDEX idx_permissions_active ON user_permissions(is_active);
CREATE INDEX idx_audit_user_timestamp ON audit_logs(user_name, action_timestamp DESC);
CREATE INDEX idx_audit_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO app_manager;
GRANT CONNECT ON DATABASE postgres TO data_analyst;
GRANT CONNECT ON DATABASE postgres TO project_lead;

GRANT USAGE ON SCHEMA public TO app_manager;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO project_lead;
GRANT USAGE ON SCHEMA analytics TO app_manager;
GRANT USAGE ON SCHEMA analytics TO data_analyst;
GRANT USAGE ON SCHEMA operations TO app_manager;
GRANT USAGE ON SCHEMA operations TO project_lead;

GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_lead;

GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON departments TO project_lead;

GRANT SELECT, INSERT, UPDATE ON employee_data TO app_manager;
GRANT SELECT ON employee_data TO data_analyst;
GRANT SELECT ON employee_data TO project_lead;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_lead;

GRANT SELECT, INSERT ON role_assignments TO app_manager;
GRANT SELECT ON role_assignments TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_manager;
GRANT SELECT ON user_permissions TO data_analyst;

GRANT SELECT, INSERT ON audit_logs TO app_manager;
GRANT SELECT ON audit_logs TO data_analyst;

GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_manager;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_lead;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_manager;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO project_lead;
GRANT USAGE, SELECT ON SEQUENCE employee_data_employee_id_seq TO app_manager;
GRANT USAGE, SELECT ON SEQUENCE employee_data_employee_id_seq TO project_lead;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO app_manager;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO project_lead;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_assignment_id_seq TO app_manager;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_manager;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_manager;

INSERT INTO departments (department_name, department_code, budget_allocated, manager_name, location) VALUES
  ('Engineering', 'ENG', 500000.00, 'John Smith', 'Building A'),
  ('Sales', 'SALES', 300000.00, 'Sarah Johnson', 'Building B'),
  ('Marketing', 'MKT', 200000.00, 'Michael Brown', 'Building C'),
  ('Human Resources', 'HR', 150000.00, 'Emily Davis', 'Building A');

INSERT INTO projects (project_name, project_code, start_date, end_date, budget, status) VALUES
  ('Enterprise Portal', 'EP-2024', '2024-01-15', '2024-12-31', 250000.00, 'IN_PROGRESS'),
  ('Mobile App Development', 'MAD-2024', '2024-02-01', '2024-10-31', 180000.00, 'PLANNING'),
  ('Cloud Migration', 'CM-2024', '2024-03-01', '2024-09-30', 320000.00, 'IN_PROGRESS');

INSERT INTO employee_data (first_name, last_name, email, phone_number, hire_date, department_id, salary, position_title, is_active) VALUES
  ('Robert', 'Wilson', 'robert.wilson@company.com', '555-0101', '2022-06-15', 1, 95000.00, 'Senior Engineer', true),
  ('Jennifer', 'Martinez', 'jennifer.martinez@company.com', '555-0102', '2023-01-10', 1, 85000.00, 'Software Engineer', true),
  ('David', 'Taylor', 'david.taylor@company.com', '555-0103', '2021-09-20', 2, 75000.00, 'Sales Executive', true),
  ('Lisa', 'Anderson', 'lisa.anderson@company.com', '555-0104', '2023-03-05', 3, 70000.00, 'Marketing Specialist', true);

INSERT INTO role_assignments (employee_id, role_name, assigned_date, is_current) VALUES
  (1, 'Project Manager', '2024-01-01', true),
  (1, 'Technical Lead', '2024-01-01', true),
  (2, 'Developer', '2024-01-15', true),
  (3, 'Sales Representative', '2024-01-01', true),
  (4, 'Content Manager', '2024-02-01', true);

INSERT INTO user_permissions (user_name, resource_type, resource_name, permission_level, granted_by) VALUES
  ('app_manager', 'TABLE', 'projects', 'ADMIN', 'postgres'),
  ('app_manager', 'TABLE', 'employee_data', 'ADMIN', 'postgres'),
  ('app_manager', 'TABLE', 'departments', 'ADMIN', 'postgres'),
  ('data_analyst', 'TABLE', 'projects', 'READ', 'postgres'),
  ('data_analyst', 'TABLE', 'employee_data', 'READ', 'postgres'),
  ('project_lead', 'TABLE', 'project_tasks', 'WRITE', 'postgres'),
  ('project_lead', 'TABLE', 'projects', 'WRITE', 'postgres');