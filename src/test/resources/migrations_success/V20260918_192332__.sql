DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS app_viewer;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12, 2),
  hire_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget_amount NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'PLANNING',
  priority_level VARCHAR(50),
  is_archived BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100) NOT NULL,
  assignment_date DATE NOT NULL,
  completion_date DATE,
  hours_allocated NUMERIC(10, 2),
  is_lead BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  system_role VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  expiry_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  assigned_by VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  system_role VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  can_read BOOLEAN DEFAULT FALSE,
  can_write BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(system_role, resource_name, permission_type)
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  affected_record_id INTEGER,
  changed_by VARCHAR(255),
  old_values TEXT,
  new_values TEXT,
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  is_sensitive BOOLEAN DEFAULT FALSE,
  audit_status VARCHAR(50) DEFAULT 'RECORDED'
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_developer;
GRANT SELECT, INSERT ON audit_logs TO app_developer;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON employees TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
GRANT SELECT ON audit_logs TO app_auditor;
GRANT SELECT ON role_assignments TO app_auditor;
GRANT SELECT ON user_permissions TO app_auditor;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_type ON audit_logs(operation_type);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE project_assignments OWNER TO app_admin;
ALTER TABLE role_assignments OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

INSERT INTO departments (department_name, department_code, description, budget_allocation) VALUES
('Engineering', 'ENG', 'Software and Systems Engineering Department', 500000.00),
('Sales', 'SAL', 'Sales and Business Development Department', 300000.00),
('Human Resources', 'HR', 'Human Resources and Administration', 200000.00),
('Finance', 'FIN', 'Financial Planning and Analysis', 250000.00);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, job_title, salary, hire_date) VALUES
('John', 'Smith', 'john.smith@company.com', '+1-555-0101', 1, 'Senior Software Engineer', 150000.00, '2020-01-15'),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '+1-555-0102', 1, 'Lead Architect', 180000.00, '2019-06-01'),
('Michael', 'Williams', 'michael.williams@company.com', '+1-555-0103', 2, 'Sales Manager', 120000.00, '2021-03-20'),
('Emily', 'Davis', 'emily.davis@company.com', '+1-555-0104', 3, 'HR Specialist', 85000.00, '2022-02-10'),
('Robert', 'Brown', 'robert.brown@company.com', '+1-555-0105', 4, 'Financial Analyst', 95000.00, '2020-09-05');

INSERT INTO projects (project_name, project_code, department_id, project_description, start_date, end_date, budget_amount, status, priority_level) VALUES
('Cloud Migration Initiative', 'CMI-2024', 1, 'Migrate legacy systems to cloud infrastructure', '2024-01-10', '2024-12-31', 750000.00, 'IN_PROGRESS', 'HIGH'),
('Customer Portal Development', 'CPD-2024', 1, 'Build new customer-facing portal application', '2024-02-01', '2024-10-31', 500000.00, 'IN_PROGRESS', 'HIGH'),
('Market Expansion Q1', 'MEX-Q1', 2, 'Expand sales operations into new markets', '2024-01-01', '2024-03-31', 400000.00, 'PLANNING', 'MEDIUM'),
('HR System Modernization', 'HSM-2024', 3, 'Update and modernize HR management systems', '2024-03-15', '2024-11-30', 300000.00, 'PLANNING', 'MEDIUM');

INSERT INTO project_assignments (project_id, employee_id, role_on_project, assignment_date, hours_allocated, is_lead) VALUES
(1, 2, 'Technical Lead', '2024-01-10', 40.00, TRUE),
(1, 1, 'Senior Developer', '2024-01-10', 35.00, FALSE),
(2, 1, 'Senior Developer', '2024-02-01', 30.00, FALSE),
(2, 2, 'Architect', '2024-02-01', 20.00, TRUE),
(3, 3, 'Sales Manager', '2024-01-01', 25.00, TRUE),
(4, 4, 'HR Specialist', '2024-03-15', 30.00, TRUE);

INSERT INTO role_assignments (employee_id, system_role, assigned_date, is_active, assigned_by) VALUES
(1, 'app_developer', '2024-01-01', TRUE, 'admin'),
(2, 'app_developer', '2024-01-01', TRUE, 'admin'),
(3, 'app_developer', '2024-01-01', TRUE, 'admin'),
(4, 'app_developer', '2024-01-01', TRUE, 'admin'),
(5, 'app_developer', '2024-01-01', TRUE, 'admin');

INSERT INTO user_permissions (system_role, resource_name, permission_type, can_read, can_write, can_update, can_delete) VALUES
('app_developer', 'departments', 'ADMIN', TRUE, TRUE, TRUE, FALSE),
('app_developer', 'employees', 'ADMIN', TRUE, TRUE, TRUE, FALSE),
('app_developer', 'projects', 'ADMIN', TRUE, TRUE, TRUE, FALSE),
('app_developer', 'project_assignments', 'ADMIN', TRUE, TRUE, TRUE, FALSE),
('app_viewer', 'departments', 'VIEW', TRUE, FALSE, FALSE, FALSE),
('app_viewer', 'employees', 'VIEW', TRUE, FALSE, FALSE, FALSE),
('app_viewer', 'projects', 'VIEW', TRUE, FALSE, FALSE, FALSE),
('app_auditor', 'audit_logs', 'AUDIT', TRUE, FALSE, FALSE, FALSE),
('app_auditor', 'user_permissions', 'AUDIT', TRUE, FALSE, FALSE, FALSE);