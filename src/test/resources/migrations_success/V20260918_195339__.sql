DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS read_only_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  manager_name VARCHAR(255),
  location VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'active',
  manager_id INTEGER REFERENCES employees(employee_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CHECK (salary > 0 AND employment_status IN ('active', 'inactive', 'on_leave', 'terminated'))
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL,
  status VARCHAR(50) DEFAULT 'planning',
  priority_level INTEGER DEFAULT 3,
  created_by INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CHECK (end_date IS NULL OR end_date >= start_date),
  CHECK (budget >= 0 AND priority_level BETWEEN 1 AND 5),
  CHECK (status IN ('planning', 'in_progress', 'completed', 'on_hold', 'cancelled'))
);

CREATE TABLE project_members (
  member_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
  start_date DATE NOT NULL,
  end_date DATE,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id),
  CHECK (allocation_percentage BETWEEN 0 AND 100),
  CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE role_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  permission_level INTEGER DEFAULT 1,
  assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  notes TEXT,
  CHECK (permission_level BETWEEN 1 AND 5),
  CHECK (expiration_date IS NULL OR expiration_date > assignment_date)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  permission_granted BOOLEAN DEFAULT TRUE,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(255),
  notes TEXT,
  UNIQUE(role_name, resource_type, action_type),
  CHECK (action_type IN ('create', 'read', 'update', 'delete', 'execute', 'approve'))
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(10) NOT NULL,
  record_id INTEGER,
  changed_columns TEXT[],
  old_values JSONB,
  new_values JSONB,
  changed_by VARCHAR(255),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_project_members_employee_id ON project_members(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_active ON role_assignments(is_active);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT USAGE ON SCHEMA public TO read_only_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_members_member_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;

GRANT SELECT, INSERT ON audit_logs TO audit_user;
GRANT USAGE ON SEQUENCE audit_logs_log_id_seq TO audit_user;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON role_assignments TO read_only_user;
GRANT SELECT ON user_permissions TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;

REVOKE ALL PRIVILEGES ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_user, audit_user, read_only_user;

INSERT INTO departments (department_name, department_code, description, budget_allocation, manager_name, location) VALUES
('Engineering', 'ENG', 'Software and infrastructure development team', 500000.00, 'John Smith', 'Building A'),
('Sales', 'SALES', 'Customer acquisition and account management', 300000.00, 'Jane Doe', 'Building B'),
('Operations', 'OPS', 'Daily operations and support services', 200000.00, 'Robert Johnson', 'Building A');

INSERT INTO employees (first_name, last_name, email, phone_number, department_id, hire_date, salary, employment_status, manager_id, is_active) VALUES
('John', 'Smith', 'john.smith@company.com', '+1-555-0101', 1, '2020-01-15', 85000.00, 'active', NULL, TRUE),
('Jane', 'Doe', 'jane.doe@company.com', '+1-555-0102', 2, '2019-06-20', 75000.00, 'active', NULL, TRUE),
('Robert', 'Johnson', 'robert.johnson@company.com', '+1-555-0103', 3, '2021-03-10', 70000.00, 'active', NULL, TRUE),
('Alice', 'Williams', 'alice.williams@company.com', '+1-555-0104', 1, '2022-02-14', 65000.00, 'active', 1, TRUE),
('Michael', 'Brown', 'michael.brown@company.com', '+1-555-0105', 1, '2022-05-01', 62000.00, 'active', 1, TRUE);

INSERT INTO projects (project_name, project_description, department_id, start_date, end_date, budget, status, priority_level, created_by) VALUES
('Website Redesign', 'Complete redesign of company website with modern UI/UX', 1, '2024-01-01', '2024-06-30', 150000.00, 'in_progress', 2, 1),
('Mobile App Development', 'Native mobile application for iOS and Android', 1, '2024-02-01', '2024-12-31', 250000.00, 'in_progress', 1, 1),
('Client Retention Program', 'Strategic initiative to improve customer retention', 2, '2024-01-15', '2024-09-30', 100000.00, 'planning', 3, 2);

INSERT INTO role_assignments (employee_id, role_name, permission_level, assignment_date, is_active) VALUES
(1, 'Engineering Manager', 5, CURRENT_TIMESTAMP, TRUE),
(2, 'Sales Director', 5, CURRENT_TIMESTAMP, TRUE),
(3, 'Operations Manager', 4, CURRENT_TIMESTAMP, TRUE),
(4, 'Senior Developer', 3, CURRENT_TIMESTAMP, TRUE),
(5, 'Developer', 2, CURRENT_TIMESTAMP, TRUE);

INSERT INTO user_permissions (role_name, resource_type, action_type, permission_granted, granted_by) VALUES
('Engineering Manager', 'projects', 'create', TRUE, 'admin'),
('Engineering Manager', 'projects', 'read', TRUE, 'admin'),
('Engineering Manager', 'projects', 'update', TRUE, 'admin'),
('Engineering Manager', 'projects', 'delete', TRUE, 'admin'),
('Engineering Manager', 'employees', 'read', TRUE, 'admin'),
('Engineering Manager', 'employees', 'update', TRUE, 'admin'),
('Senior Developer', 'projects', 'read', TRUE, 'admin'),
('Senior Developer', 'projects', 'update', TRUE, 'admin'),
('Developer', 'projects', 'read', TRUE, 'admin'),
('Sales Director', 'projects', 'read', TRUE, 'admin'),
('Sales Director', 'projects', 'approve', TRUE, 'admin');