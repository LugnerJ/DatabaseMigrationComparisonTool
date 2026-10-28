DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  parent_department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  manager_id INTEGER REFERENCES employees(employee_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
  priority_level INTEGER DEFAULT 5 CHECK (priority_level >= 1 AND priority_level <= 10),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
  member_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_in_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_current BOOLEAN DEFAULT TRUE,
  notes TEXT
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  permission_action VARCHAR(50) NOT NULL,
  grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoke_date TIMESTAMP,
  is_granted BOOLEAN DEFAULT TRUE,
  granted_by VARCHAR(100),
  UNIQUE(role_name, resource_type, permission_action)
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  action_type VARCHAR(50) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  employee_id INTEGER REFERENCES employees(employee_id),
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address INET,
  user_session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_project_members_employee ON project_members(employee_id);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_current ON role_assignments(is_current);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_user_permissions_is_granted ON user_permissions(is_granted);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite, app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO app_admin;

INSERT INTO departments (department_name, department_code, budget_allocation, is_active) VALUES ('Engineering', 'ENG', 500000.00, TRUE), ('Human Resources', 'HR', 200000.00, TRUE), ('Finance', 'FIN', 300000.00, TRUE), ('Operations', 'OPS', 250000.00, TRUE), ('Marketing', 'MKT', 180000.00, TRUE);

INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, manager_id, is_active) VALUES ('Alice', 'Johnson', 'alice.johnson@company.com', '+1-555-0101', '2020-01-15', 95000.00, 1, NULL, TRUE), ('Bob', 'Smith', 'bob.smith@company.com', '+1-555-0102', '2019-06-01', 105000.00, 1, 1, TRUE), ('Carol', 'Williams', 'carol.williams@company.com', '+1-555-0103', '2021-03-20', 75000.00, 2, NULL, TRUE), ('David', 'Brown', 'david.brown@company.com', '+1-555-0104', '2022-01-10', 65000.00, 3, NULL, TRUE);

INSERT INTO projects (project_name, project_description, start_date, end_date, budget, department_id, project_status, priority_level) VALUES ('Mobile App Redesign', 'Complete overhaul of mobile application interface and backend services', '2024-01-01', '2024-06-30', 250000.00, 1, 'ACTIVE', 9), ('Annual Audit', 'Financial audit for fiscal year 2024', '2024-02-01', '2024-04-30', 80000.00, 3, 'ACTIVE', 8), ('HR System Upgrade', 'Implementation of new human resources management system', '2024-03-01', '2024-08-31', 120000.00, 2, 'PLANNING', 7);

INSERT INTO project_members (project_id, employee_id, role_in_project, allocation_percentage, start_date, end_date) VALUES (1, 1, 'Project Lead', 80.00, '2024-01-01', '2024-06-30'), (1, 2, 'Senior Developer', 100.00, '2024-01-01', '2024-06-30'), (2, 4, 'Financial Analyst', 50.00, '2024-02-01', '2024-04-30'), (3, 3, 'Project Manager', 90.00, '2024-03-01', '2024-08-31');

INSERT INTO role_assignments (employee_id, role_name, is_current, notes) VALUES (1, 'Engineering Manager', TRUE, 'Manages engineering department operations'), (2, 'Senior Engineer', TRUE, 'Leading technical implementation'), (3, 'HR Coordinator', TRUE, 'Coordinating HR initiatives'), (4, 'Financial Analyst', TRUE, 'Analyzing financial data');

INSERT INTO user_permissions (role_name, resource_type, permission_action, is_granted, granted_by) VALUES ('Engineering Manager', 'projects', 'CREATE', TRUE, 'admin'), ('Engineering Manager', 'projects', 'UPDATE', TRUE, 'admin'), ('Engineering Manager', 'employees', 'READ', TRUE, 'admin'), ('Senior Engineer', 'projects', 'READ', TRUE, 'admin'), ('Senior Engineer', 'projects', 'UPDATE', TRUE, 'admin'), ('HR Coordinator', 'employees', 'CREATE', TRUE, 'admin'), ('HR Coordinator', 'employees', 'UPDATE', TRUE, 'admin'), ('Financial Analyst', 'projects', 'READ', TRUE, 'admin'), ('Financial Analyst', 'departments', 'READ', TRUE, 'admin');