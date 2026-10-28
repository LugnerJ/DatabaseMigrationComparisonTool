DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS time_tracking CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP SCHEMA IF EXISTS audit_schema CASCADE;
DROP SCHEMA IF EXISTS project_management CASCADE;
DROP SCHEMA IF EXISTS hr_management CASCADE;
DROP USER IF EXISTS employee_user;
DROP USER IF EXISTS audit_officer;
DROP USER IF EXISTS project_lead;
DROP USER IF EXISTS hr_manager;

CREATE SCHEMA hr_management;
CREATE SCHEMA project_management;
CREATE SCHEMA audit_schema;

CREATE TABLE hr_management.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  salary NUMERIC(12, 2),
  department_id INTEGER NOT NULL REFERENCES hr_management.departments(department_id),
  manager_id INTEGER REFERENCES hr_management.employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_employment_status CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED'))
);

CREATE TABLE project_management.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES hr_management.departments(department_id),
  project_lead_id INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  start_date DATE NOT NULL,
  expected_end_date DATE,
  actual_end_date DATE,
  budget NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_project_status CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
  CONSTRAINT valid_dates CHECK (expected_end_date IS NULL OR expected_end_date >= start_date)
);

CREATE TABLE project_management.project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES project_management.projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
  task_status VARCHAR(50) DEFAULT 'TODO',
  priority_level VARCHAR(20) DEFAULT 'MEDIUM',
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_task_status CHECK (task_status IN ('TODO', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED', 'BLOCKED')),
  CONSTRAINT valid_priority CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL'))
);

CREATE TABLE project_management.time_tracking (
  time_entry_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES project_management.projects(project_id),
  task_id INTEGER REFERENCES project_management.project_tasks(task_id),
  hours_worked NUMERIC(8, 2) NOT NULL,
  work_date DATE NOT NULL,
  description TEXT,
  billable BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_hours CHECK (hours_worked > 0 AND hours_worked <= 24)
);

CREATE TABLE hr_management.role_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assignment_date DATE NOT NULL,
  end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_role_name CHECK (role_name IN ('ADMIN', 'MANAGER', 'LEAD', 'DEVELOPER', 'ANALYST', 'CONTRACTOR'))
);

CREATE TABLE hr_management.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
  schema_name VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  permission_type VARCHAR(50) NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  CONSTRAINT valid_permission_type CHECK (permission_type IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE', 'ALL'))
);

CREATE TABLE audit_schema.audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  user_name VARCHAR(100) NOT NULL,
  row_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  CONSTRAINT valid_operation CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE'))
);

CREATE INDEX idx_employees_department ON hr_management.employees(department_id);
CREATE INDEX idx_employees_manager ON hr_management.employees(manager_id);
CREATE INDEX idx_employees_email ON hr_management.employees(email_address);
CREATE INDEX idx_projects_department ON project_management.projects(department_id);
CREATE INDEX idx_projects_lead ON project_management.projects(project_lead_id);
CREATE INDEX idx_tasks_project ON project_management.project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_management.project_tasks(assigned_to);
CREATE INDEX idx_time_tracking_employee ON project_management.time_tracking(employee_id);
CREATE INDEX idx_time_tracking_project ON project_management.time_tracking(project_id);
CREATE INDEX idx_time_tracking_date ON project_management.time_tracking(work_date);
CREATE INDEX idx_role_assignments_employee ON hr_management.role_assignments(employee_id);
CREATE INDEX idx_permissions_employee ON hr_management.user_permissions(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_schema.audit_logs(operation_timestamp);
CREATE INDEX idx_audit_logs_user ON audit_schema.audit_logs(user_name);
CREATE INDEX idx_audit_logs_table ON audit_schema.audit_logs(table_name);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_officer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA hr_management TO hr_manager;
GRANT USAGE ON SCHEMA project_management TO project_lead;
GRANT USAGE ON SCHEMA audit_schema TO audit_officer;
GRANT USAGE ON SCHEMA hr_management TO employee_user;
GRANT USAGE ON SCHEMA project_management TO employee_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_management TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA project_management TO project_lead;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO audit_officer;
GRANT SELECT ON ALL TABLES IN SCHEMA hr_management TO employee_user;
GRANT SELECT, INSERT, UPDATE ON project_management.time_tracking TO employee_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA project_management TO project_lead;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_schema TO audit_officer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO employee_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA project_management TO employee_user;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA hr_management TO hr_manager;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA project_management TO project_lead;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA audit_schema TO audit_officer;

INSERT INTO hr_management.departments (department_name, department_code, description, budget_allocation) VALUES
('Engineering', 'ENG', 'Software and Systems Engineering Department', 500000.00),
('Human Resources', 'HR', 'Human Resources and Recruitment', 150000.00),
('Finance', 'FIN', 'Financial Planning and Analysis', 200000.00),
('Sales', 'SALES', 'Sales and Business Development', 300000.00),
('Operations', 'OPS', 'Operations and Process Management', 250000.00);

INSERT INTO hr_management.employees (first_name, last_name, email_address, phone_number, date_of_birth, hire_date, employment_status, salary, department_id, manager_id) VALUES
('John', 'Doe', 'john.doe@company.com', '555-0101', '1985-03-15', '2015-01-10', 'ACTIVE', 95000.00, 1, NULL),
('Jane', 'Smith', 'jane.smith@company.com', '555-0102', '1988-07-22', '2016-05-15', 'ACTIVE', 85000.00, 1, 1),
('Michael', 'Johnson', 'michael.johnson@company.com', '555-0103', '1990-11-08', '2018-03-01', 'ACTIVE', 75000.00, 1, 1),
('Sarah', 'Williams', 'sarah.williams@company.com', '555-0104', '1987-02-14', '2017-06-20', 'ACTIVE', 80000.00, 2, NULL),
('Robert', 'Brown', 'robert.brown@company.com', '555-0105', '1989-09-30', '2017-09-15', 'ACTIVE', 90000.00, 3, NULL),
('Emily', 'Davis', 'emily.davis@company.com', '555-0106', '1991-05-11', '2019-02-01', 'ACTIVE', 70000.00, 4, 5),
('David', 'Miller', 'david.miller@company.com', '555-0107', '1986-12-25', '2014-11-10', 'ACTIVE', 92000.00, 5, NULL),
('Lisa', 'Wilson', 'lisa.wilson@company.com', '555-0108', '1992-08-18', '2020-01-15', 'ACTIVE', 68000.00, 3, 5);

INSERT INTO project_management.projects (project_name, project_description, department_id, project_lead_id, project_status, start_date, expected_end_date, budget) VALUES
('Cloud Migration Initiative', 'Migrate legacy systems to cloud infrastructure', 1, 1, 'ACTIVE', '2023-06-01', '2024-12-31', 450000.00),
('Customer Portal Redesign', 'Complete redesign of customer-facing portal', 1, 2, 'ACTIVE', '2023-09-15', '2024-06-30', 320000.00),
('Data Analytics Platform', 'Build comprehensive analytics and reporting platform', 3, 5, 'PLANNING', '2024-01-01', '2024-09-30', 280000.00),
('Mobile App Development', 'Develop native mobile applications for iOS and Android', 1, 1, 'ACTIVE', '2023-11-01', '2024-08-31', 380000.00);

INSERT INTO project_management.project_tasks (project_id, task_name, task_description, assigned_to, task_status, priority_level, estimated_hours, due_date) VALUES
(1, 'Infrastructure Assessment', 'Assess current infrastructure and plan cloud migration strategy', 1, 'COMPLETED', 'HIGH', 40.00, '2023-07-15'),
(1, 'AWS Setup and Configuration', 'Setup AWS accounts and configure networking', 2, 'IN_PROGRESS', 'HIGH', 60.00, '2024-02-28'),
(1, 'Database Migration', 'Migrate production databases to RDS', 3, 'TODO', 'CRITICAL', 80.00, '2024-03-31'),
(2, 'UI/UX Design', 'Create mockups and design specifications', 2, 'COMPLETED', 'HIGH', 50.00, '2023-10-15'),
(2, 'Frontend Development', 'Build responsive front-end components', 3, 'IN_PROGRESS', 'HIGH', 100.00, '2024-04-30'),
(2, 'Backend API Development', 'Develop RESTful API endpoints', 1, 'IN_PROGRESS', 'HIGH', 120.00, '2024-05-15'),
(3, 'Requirements Gathering', 'Collect business requirements and technical specifications', 5, 'TODO', 'MEDIUM', 30.00, '2024-02-15'),
(3, 'Data Pipeline Development', 'Build ETL pipelines for data ingestion', 1, 'TODO', 'HIGH', 90.00, '2024-05-30'),
(4, 'App Architecture Design', 'Design mobile app architecture and technical stack', 1, 'IN_PROGRESS', 'HIGH', 45.00, '2024-01-31'),
(4, 'iOS Development', 'Develop iOS native application', 2, 'TODO', 'HIGH', 150.00, '2024-06-30'),
(4, 'Android Development', 'Develop Android native application', 3, 'TODO', 'HIGH', 150.00, '2024-06-30');

INSERT INTO project_management.time_tracking (employee_id, project_id, task_id, hours_worked, work_date, description, billable) VALUES
(1, 1, 1, 8.00, '2023-07-10', 'Infrastructure analysis and documentation', TRUE),
(1, 1, 1, 8.00, '2023-07-11', 'Cloud provider comparison and selection', TRUE),
(2, 1, 2, 8.00, '2024-01-15', 'AWS account setup and initial configuration', TRUE),
(2, 1, 2, 8.00, '2024-01-16', 'VPC and security group configuration', TRUE),
(2, 2, 4, 8.00, '2023-10-10', 'UI design mockups creation', TRUE),
(3, 2, 5, 8.00, '2024-02-01', 'React component development', TRUE),
(1, 2, 6, 8.00, '2024-02-05', 'API endpoint development', TRUE),
(1, 4, 9, 8.00, '2024-01-10', 'Mobile app architecture design', TRUE),
(3, 1, 2, 6.00, '2024-01-20', 'AWS infrastructure review and testing', TRUE),
(6, 4, 10, 7.50, '2024-01-12', 'Research and planning', FALSE);

INSERT INTO hr_management.role_assignments (employee_id, role_name, assignment_date, is_active) VALUES
(1, 'LEAD', '2015-01-10', TRUE),
(2, 'DEVELOPER', '2016-05-15', TRUE),
(3, 'DEVELOPER', '2018-03-01', TRUE),
(4, 'MANAGER', '2017-06-20', TRUE),
(5, 'LEAD', '2017-09-15', TRUE),
(6, 'DEVELOPER', '2019-02-01', TRUE),
(7, 'MANAGER', '2014-11-10', TRUE),
(8, 'ANALYST', '2020-01-15', TRUE);

INSERT INTO hr_management.user_permissions (employee_id, schema_name, table_name, permission_type, granted_by) VALUES
(1, 'hr_management', 'employees', 'SELECT', 'admin'),
(1, 'project_management', 'projects', 'ALL', 'admin'),
(1, 'project_management', 'project_tasks', 'ALL', 'admin'),
(2, 'hr_management', 'employees', 'SELECT', 'admin'),
(2, 'project_management', 'projects', 'SELECT', 'admin'),
(2, 'project_management', 'project_tasks', 'INSERT', 'admin'),
(2, 'project_management', 'time_tracking', 'INSERT', 'admin'),
(3, 'project_management', 'projects', 'SELECT', 'admin'),
(3, 'project_management', 'project_tasks', 'UPDATE', 'admin'),
(5, 'hr_management', 'employees', 'SELECT', 'admin'),
(5, 'project_management', 'projects', 'ALL', 'admin'),
(7, 'audit_schema', 'audit_logs', 'SELECT', 'admin');

INSERT INTO audit_schema.audit_logs (table_name, operation_type, user_name, row_id, operation_timestamp) VALUES
('departments', 'INSERT', 'postgres', 1, CURRENT_TIMESTAMP),
('employees', 'INSERT', 'postgres', 1, CURRENT_TIMESTAMP),
('employees', 'UPDATE', 'hr_manager', 1, CURRENT_TIMESTAMP),
('projects', 'INSERT', 'postgres', 1, CURRENT_TIMESTAMP),
('project_tasks', 'INSERT', 'postgres', 1, CURRENT_TIMESTAMP),
('time_tracking', 'INSERT', 'employee_user', 1, CURRENT_TIMESTAMP),
('role_assignments', 'INSERT', 'postgres', 1, CURRENT_TIMESTAMP);