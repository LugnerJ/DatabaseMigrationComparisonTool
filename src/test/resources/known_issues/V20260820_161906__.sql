DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS business_logic;
CREATE SCHEMA IF NOT EXISTS audit_schema;
CREATE SCHEMA IF NOT EXISTS reporting;

GRANT USAGE ON SCHEMA business_logic TO app_user;
GRANT USAGE ON SCHEMA business_logic TO read_only_user;
GRANT USAGE ON SCHEMA business_logic TO admin_user;
GRANT USAGE ON SCHEMA audit_schema TO app_user;
GRANT USAGE ON SCHEMA audit_schema TO admin_user;
GRANT USAGE ON SCHEMA reporting TO read_only_user;
GRANT USAGE ON SCHEMA reporting TO admin_user;

CREATE TABLE business_logic.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  contact_email VARCHAR(255),
  phone_number VARCHAR(20),
  headquarters_address TEXT,
  founded_year INTEGER CHECK (founded_year > 1800 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE))
);

CREATE TABLE business_logic.departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES business_logic.organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) UNIQUE NOT NULL,
  budget_allocation NUMERIC(12, 2) CHECK (budget_allocation >= 0),
  head_of_department VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE business_logic.employees (
  employee_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES business_logic.departments(department_id),
  organization_id BIGINT NOT NULL REFERENCES business_logic.organizations(organization_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  date_of_birth DATE NOT NULL CHECK (date_of_birth < CURRENT_DATE - INTERVAL '18 years'),
  hire_date DATE NOT NULL CHECK (hire_date <= CURRENT_DATE),
  salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'ON_LEAVE', 'TERMINATED', 'INACTIVE')),
  manager_id BIGINT REFERENCES business_logic.employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES business_logic.organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES business_logic.departments(department_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
  start_date DATE NOT NULL CHECK (start_date <= CURRENT_DATE),
  expected_end_date DATE,
  actual_end_date DATE,
  project_budget NUMERIC(12, 2) CHECK (project_budget > 0),
  allocated_budget NUMERIC(12, 2) CHECK (allocated_budget >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES business_logic.projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES business_logic.employees(employee_id),
  assignment_role VARCHAR(150),
  assignment_start_date DATE NOT NULL CHECK (assignment_start_date <= CURRENT_DATE),
  assignment_end_date DATE,
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE business_logic.tasks (
  task_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES business_logic.projects(project_id),
  assigned_to BIGINT NOT NULL REFERENCES business_logic.employees(employee_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50) DEFAULT 'TODO' CHECK (task_status IN ('TODO', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED', 'BLOCKED')),
  priority_level INTEGER CHECK (priority_level BETWEEN 1 AND 5),
  estimated_hours NUMERIC(8, 2) CHECK (estimated_hours > 0),
  actual_hours NUMERIC(8, 2) CHECK (actual_hours >= 0),
  due_date DATE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_schema.change_log (
  change_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id BIGINT NOT NULL,
  change_type VARCHAR(50) NOT NULL CHECK (change_type IN ('INSERT', 'UPDATE', 'DELETE')),
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  change_description TEXT,
  session_id VARCHAR(255)
);

CREATE TABLE audit_schema.access_log (
  access_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  accessed_schema VARCHAR(255),
  accessed_table VARCHAR(255),
  access_type VARCHAR(50) CHECK (access_type IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE', 'EXECUTE')),
  access_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  was_successful BOOLEAN DEFAULT TRUE,
  error_message TEXT,
  session_id VARCHAR(255)
);

CREATE TABLE reporting.salary_reports (
  report_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES business_logic.organizations(organization_id),
  department_id BIGINT REFERENCES business_logic.departments(department_id),
  total_employees INTEGER NOT NULL CHECK (total_employees >= 0),
  total_salary_expense NUMERIC(15, 2) CHECK (total_salary_expense >= 0),
  average_salary NUMERIC(10, 2) CHECK (average_salary >= 0),
  median_salary NUMERIC(10, 2) CHECK (median_salary >= 0),
  min_salary NUMERIC(10, 2) CHECK (min_salary >= 0),
  max_salary NUMERIC(10, 2) CHECK (max_salary >= 0),
  report_period_start DATE NOT NULL,
  report_period_end DATE NOT NULL CHECK (report_period_end >= report_period_start),
  generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reporting.project_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES business_logic.projects(project_id),
  total_tasks_assigned INTEGER NOT NULL CHECK (total_tasks_assigned >= 0),
  tasks_completed INTEGER NOT NULL CHECK (tasks_completed >= 0),
  tasks_in_progress INTEGER NOT NULL CHECK (tasks_in_progress >= 0),
  tasks_blocked INTEGER NOT NULL CHECK (tasks_blocked >= 0),
  total_estimated_hours NUMERIC(10, 2) CHECK (total_estimated_hours >= 0),
  total_actual_hours NUMERIC(10, 2) CHECK (total_actual_hours >= 0),
  budget_utilization_percentage NUMERIC(5, 2) CHECK (budget_utilization_percentage >= 0 AND budget_utilization_percentage <= 100),
  metric_calculation_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  project_health_status VARCHAR(50) CHECK (project_health_status IN ('HEALTHY', 'AT_RISK', 'CRITICAL'))
);

CREATE INDEX idx_organizations_name ON business_logic.organizations(organization_name);
CREATE INDEX idx_organizations_active ON business_logic.organizations(is_active);
CREATE INDEX idx_departments_org ON business_logic.departments(organization_id);
CREATE INDEX idx_departments_code ON business_logic.departments(department_code);
CREATE INDEX idx_employees_dept ON business_logic.employees(department_id);
CREATE INDEX idx_employees_org ON business_logic.employees(organization_id);
CREATE INDEX idx_employees_email ON business_logic.employees(email_address);
CREATE INDEX idx_employees_status ON business_logic.employees(employment_status);
CREATE INDEX idx_employees_manager ON business_logic.employees(manager_id);
CREATE INDEX idx_projects_org ON business_logic.projects(organization_id);
CREATE INDEX idx_projects_dept ON business_logic.projects(department_id);
CREATE INDEX idx_projects_status ON business_logic.projects(project_status);
CREATE INDEX idx_projects_dates ON business_logic.projects(start_date, expected_end_date);
CREATE INDEX idx_assignments_project ON business_logic.project_assignments(project_id);
CREATE INDEX idx_assignments_employee ON business_logic.project_assignments(employee_id);
CREATE INDEX idx_tasks_project ON business_logic.tasks(project_id);
CREATE INDEX idx_tasks_assigned ON business_logic.tasks(assigned_to);
CREATE INDEX idx_tasks_status ON business_logic.tasks(task_status);
CREATE INDEX idx_tasks_priority ON business_logic.tasks(priority_level);
CREATE INDEX idx_tasks_due ON business_logic.tasks(due_date);
CREATE INDEX idx_changelog_table ON audit_schema.change_log(table_name);
CREATE INDEX idx_changelog_timestamp ON audit_schema.change_log(change_timestamp);
CREATE INDEX idx_changelog_user ON audit_schema.change_log(changed_by);
CREATE INDEX idx_accesslog_timestamp ON audit_schema.access_log(access_timestamp);
CREATE INDEX idx_accesslog_user ON audit_schema.access_log(user_name);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA business_logic TO app_user;
GRANT SELECT, UPDATE ON business_logic.employees TO app_user;
GRANT SELECT, REFERENCES ON business_logic.organizations TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA business_logic TO read_only_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_logic TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_logic TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_logic TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA audit_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA reporting TO admin_user;

INSERT INTO business_logic.organizations (organization_name, organization_description, contact_email, phone_number, founded_year) VALUES ('TechCorp Global Solutions', 'Leading technology consulting firm', 'contact@techcorp.com', '+1-555-0001', 2010);
INSERT INTO business_logic.organizations (organization_name, organization_description, contact_email, phone_number, founded_year) VALUES ('Innovation Systems Inc', 'Digital transformation specialists', 'info@innovationsys.com', '+1-555-0002', 2015);

INSERT INTO business_logic.departments (organization_id, department_name, department_code, budget_allocation, head_of_department) VALUES (1, 'Software Engineering', 'SE-001', 500000.00, 'John Smith');
INSERT INTO business_logic.departments (organization_id, department_name, department_code, budget_allocation, head_of_department) VALUES (1, 'Project Management', 'PM-001', 300000.00, 'Sarah Johnson');
INSERT INTO business_logic.departments (organization_id, department_name, department_code, budget_allocation, head_of_department) VALUES (2, 'Consulting Services', 'CS-001', 450000.00, 'Michael Brown');

INSERT INTO business_logic.employees (department_id, organization_id, first_name, last_name, email_address, phone_number, date_of_birth, hire_date, salary, job_title, employment_status) VALUES (1, 1, 'Alice', 'Williams', 'alice.williams@techcorp.com', '+1-555-1001', '1990-05-15', '2015-08-01', 95000.00, 'Senior Software Engineer', 'ACTIVE');
INSERT INTO business_logic.employees (department_id, organization_id, first_name, last_name, email_address, phone_number, date_of_birth, hire_date, salary, job_title, employment_status) VALUES (1, 1, 'Robert', 'Davis', 'robert.davis@techcorp.com', '+1-555-1002', '1992-03-22', '2017-06-15', 85000.00, 'Software Engineer', 'ACTIVE');
INSERT INTO business_logic.employees (department_id, organization_id, first_name, last_name, email_address, phone_number, date_of_birth, hire_date, salary, job_title, employment_status) VALUES (2, 1, 'Emma', 'Martinez', 'emma.martinez@techcorp.com', '+1-555-1003', '1988-11-10', '2014-01-20', 92000.00, 'Project Manager', 'ACTIVE');
INSERT INTO business_logic.employees (department_id, organization_id, first_name, last_name, email_address, phone_number, date_of_birth, hire_date, salary, job_title, employment_status) VALUES (3, 2, 'James', 'Taylor', 'james.taylor@innovationsys.com', '+1-555-1004', '1985-07-30', '2012-09-10', 105000.00, 'Senior Consultant', 'ACTIVE');

INSERT INTO business_logic.projects (organization_id, department_id, project_name, project_description, project_status, start_date, expected_end_date, project_budget, allocated_budget) VALUES (1, 1, 'Cloud Migration Initiative', 'Enterprise cloud infrastructure migration project', 'ACTIVE', '2024-01-15', '2024-12-31', 750000.00, 450000.00);
INSERT INTO business_logic.projects (organization_id, department_id, project_name, project_description, project_status, start_date, expected_end_date, project_budget, allocated_budget) VALUES (1, 2, 'Digital Transformation Program', 'Organizational digital transformation efforts', 'ACTIVE', '2024-02-01', '2025-06-30', 1200000.00, 600000.00);
INSERT INTO business_logic.projects (organization_id, department_id, project_name, project_description, project_status, start_date, expected_end_date, project_budget, allocated_budget) VALUES (2, 3, 'Client Advisory Services', 'Strategic consulting for enterprise clients', 'ACTIVE', '2024-03-10', '2024-12-31', 500000.00, 300000.00);

INSERT INTO business_logic.project_assignments (project_id, employee_id, assignment_role, assignment_start_date, allocation_percentage) VALUES (1, 1, 'Lead Architect', '2024-01-15', 100.00);
INSERT INTO business_logic.project_assignments (project_id, employee_id, assignment_role, assignment_start_date, allocation_percentage) VALUES (1, 2, 'Senior Developer', '2024-01-15', 80.00);
INSERT INTO business_logic.project_assignments (project_id, employee_id, assignment_role, assignment_start_date, allocation_percentage) VALUES (2, 3, 'Program Manager', '2024-02-01', 100.00);
INSERT INTO business_logic.project_assignments (project_id, employee_id, assignment_role, assignment_start_date, allocation_percentage) VALUES (3, 4, 'Principal Consultant', '2024-03-10', 90.00);

INSERT INTO business_logic.tasks (project_id, assigned_to, task_name, task_description, task_status, priority_level, estimated_hours, actual_hours, due_date) VALUES (1, 1, 'Infrastructure Assessment', 'Complete assessment of current infrastructure', 'COMPLETED', 5, 40.00, 38.50, '2025-02-15');
INSERT INTO business_logic.tasks (project_id, assigned_to, task_name, task_description, task_status, priority_level, estimated_hours, actual_hours, due_date) VALUES (1, 2, 'Development Environment Setup', 'Setup cloud development environments', 'IN_PROGRESS', 4, 32.00, 28.00, '2025-03-01');
INSERT INTO business_logic.tasks (project_id, assigned_to, task_name, task_description, task_status, priority_level, estimated_hours, due_date) VALUES (2, 3, 'Stakeholder Alignment Workshop', 'Conduct stakeholder alignment workshop', 'TODO', 5, 24.00, '2025-03-15');
INSERT INTO business_logic.tasks (project_id, assigned_to, task_name, task_description, task_status, priority_level, estimated_hours, due_date) VALUES (3, 4, 'Executive Strategy Session', 'Executive strategy and planning session', 'IN_PROGRESS', 5, 16.00, '2025-04-01');