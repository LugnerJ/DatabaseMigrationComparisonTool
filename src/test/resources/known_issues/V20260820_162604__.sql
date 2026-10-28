DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_readonly;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_developer;
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS organizations CASCADE;
CREATE TABLE organizations (
  org_id BIGSERIAL PRIMARY KEY,
  org_name VARCHAR(255) NOT NULL,
  org_email VARCHAR(255) UNIQUE NOT NULL,
  org_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  org_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  org_status VARCHAR(50) NOT NULL DEFAULT 'active',
  org_country_code VARCHAR(2),
  org_registration_number VARCHAR(100) UNIQUE,
  org_metadata TEXT
);
DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
  dept_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL,
  dept_name VARCHAR(255) NOT NULL,
  dept_description TEXT,
  dept_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  dept_budget NUMERIC(15,2),
  dept_head_email VARCHAR(255),
  FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE
);
DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
  emp_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL,
  dept_id BIGINT,
  emp_firstname VARCHAR(100) NOT NULL,
  emp_lastname VARCHAR(100) NOT NULL,
  emp_email VARCHAR(255) UNIQUE NOT NULL,
  emp_phone_number VARCHAR(20),
  emp_hire_date DATE,
  emp_salary NUMERIC(12,2),
  emp_job_title VARCHAR(100),
  emp_status VARCHAR(50) DEFAULT 'active',
  emp_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  emp_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  emp_manager_id BIGINT,
  FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE,
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
  FOREIGN KEY (emp_manager_id) REFERENCES employees(emp_id)
);
DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
  proj_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL,
  proj_name VARCHAR(255) NOT NULL,
  proj_description TEXT,
  proj_start_date DATE NOT NULL,
  proj_end_date DATE,
  proj_status VARCHAR(50) DEFAULT 'planning',
  proj_budget NUMERIC(15,2),
  proj_lead_id BIGINT,
  proj_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  proj_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE,
  FOREIGN KEY (proj_lead_id) REFERENCES employees(emp_id)
);
DROP TABLE IF EXISTS project_assignments CASCADE;
CREATE TABLE project_assignments (
  assign_id BIGSERIAL PRIMARY KEY,
  proj_id BIGINT NOT NULL,
  emp_id BIGINT NOT NULL,
  assign_role VARCHAR(100),
  assign_start_date DATE NOT NULL,
  assign_end_date DATE,
  assign_allocation_percent NUMERIC(5,2),
  assign_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (proj_id) REFERENCES projects(proj_id) ON DELETE CASCADE,
  FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);
DROP TABLE IF EXISTS tasks CASCADE;
CREATE TABLE tasks (
  task_id BIGSERIAL PRIMARY KEY,
  proj_id BIGINT NOT NULL,
  assign_id BIGINT,
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50) DEFAULT 'todo',
  task_priority VARCHAR(20) DEFAULT 'medium',
  task_due_date DATE,
  task_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  task_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  task_estimated_hours NUMERIC(7,2),
  task_actual_hours NUMERIC(7,2),
  FOREIGN KEY (proj_id) REFERENCES projects(proj_id) ON DELETE CASCADE,
  FOREIGN KEY (assign_id) REFERENCES project_assignments(assign_id)
);
DROP TABLE IF EXISTS audit_logs CASCADE;
CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL,
  audit_entity_type VARCHAR(100) NOT NULL,
  audit_entity_id BIGINT NOT NULL,
  audit_action VARCHAR(50) NOT NULL,
  audit_user_id BIGINT,
  audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  audit_old_values TEXT,
  audit_new_values TEXT,
  audit_change_reason VARCHAR(255),
  FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE
);
DROP TABLE IF EXISTS budget_allocations CASCADE;
CREATE TABLE budget_allocations (
  budget_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL,
  dept_id BIGINT,
  proj_id BIGINT,
  budget_amount NUMERIC(15,2) NOT NULL,
  budget_spent NUMERIC(15,2) DEFAULT 0,
  budget_fiscal_year INTEGER NOT NULL,
  budget_category VARCHAR(100),
  budget_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  budget_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE,
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
  FOREIGN KEY (proj_id) REFERENCES projects(proj_id)
);
CREATE INDEX idx_organizations_status ON organizations(org_status);
CREATE INDEX idx_organizations_created_at ON organizations(org_created_at);
CREATE INDEX idx_departments_org_id ON departments(org_id);
CREATE INDEX idx_employees_org_id ON employees(org_id);
CREATE INDEX idx_employees_dept_id ON employees(dept_id);
CREATE INDEX idx_employees_email ON employees(emp_email);
CREATE INDEX idx_employees_status ON employees(emp_status);
CREATE INDEX idx_projects_org_id ON projects(org_id);
CREATE INDEX idx_projects_status ON projects(proj_status);
CREATE INDEX idx_project_assignments_proj_id ON project_assignments(proj_id);
CREATE INDEX idx_project_assignments_emp_id ON project_assignments(emp_id);
CREATE INDEX idx_tasks_proj_id ON tasks(proj_id);
CREATE INDEX idx_tasks_assign_id ON tasks(assign_id);
CREATE INDEX idx_tasks_status ON tasks(task_status);
CREATE INDEX idx_tasks_priority ON tasks(task_priority);
CREATE INDEX idx_audit_logs_org_id ON audit_logs(org_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(audit_timestamp);
CREATE INDEX idx_budget_allocations_org_id ON budget_allocations(org_id);
CREATE INDEX idx_budget_allocations_fiscal_year ON budget_allocations(budget_fiscal_year);
GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;
GRANT CONNECT ON DATABASE complex_migration_db TO app_developer;
GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
INSERT INTO organizations (org_name, org_email, org_country_code, org_status, org_registration_number) VALUES ('TechCorp International', 'contact@techcorp.com', 'US', 'active', 'REG-2024-00001');
INSERT INTO departments (org_id, dept_name, dept_description, dept_budget, dept_head_email) VALUES (1, 'Engineering', 'Software Development and Infrastructure', 500000.00, 'engineering@techcorp.com');
INSERT INTO departments (org_id, dept_name, dept_description, dept_budget, dept_head_email) VALUES (1, 'Sales', 'Business Development and Account Management', 300000.00, 'sales@techcorp.com');
INSERT INTO employees (org_id, dept_id, emp_firstname, emp_lastname, emp_email, emp_job_title, emp_salary, emp_hire_date, emp_status) VALUES (1, 1, 'John', 'Smith', 'john.smith@techcorp.com', 'Senior Software Engineer', 120000.00, '2022-03-15', 'active');
INSERT INTO employees (org_id, dept_id, emp_firstname, emp_lastname, emp_email, emp_job_title, emp_salary, emp_hire_date, emp_status) VALUES (1, 1, 'Sarah', 'Johnson', 'sarah.johnson@techcorp.com', 'Engineering Manager', 140000.00, '2021-06-01', 'active');
INSERT INTO employees (org_id, dept_id, emp_firstname, emp_lastname, emp_email, emp_job_title, emp_salary, emp_hire_date, emp_status, emp_manager_id) VALUES (1, 1, 'Michael', 'Brown', 'michael.brown@techcorp.com', 'Junior Software Engineer', 85000.00, '2023-09-10', 'active', 1);
INSERT INTO employees (org_id, dept_id, emp_firstname, emp_lastname, emp_email, emp_job_title, emp_salary, emp_hire_date, emp_status) VALUES (1, 2, 'Emily', 'Davis', 'emily.davis@techcorp.com', 'Sales Director', 130000.00, '2020-01-15', 'active');
INSERT INTO projects (org_id, proj_name, proj_description, proj_start_date, proj_budget, proj_lead_id, proj_status) VALUES (1, 'Cloud Migration Initiative', 'Migration of legacy systems to cloud infrastructure with full redundancy and compliance', '2024-01-01', 850000.00, 2, 'in_progress');
INSERT INTO projects (org_id, proj_name, proj_description, proj_start_date, proj_budget, proj_lead_id, proj_status) VALUES (1, 'Customer Portal Redesign', 'Complete redesign of customer-facing portal with modern UI/UX principles', '2024-02-15', 420000.00, 1, 'planning');
INSERT INTO project_assignments (proj_id, emp_id, assign_role, assign_start_date, assign_allocation_percent) VALUES (1, 1, 'Technical Lead', '2024-01-01', 100.00);
INSERT INTO project_assignments (proj_id, emp_id, assign_role, assign_start_date, assign_allocation_percent) VALUES (1, 2, 'Project Manager', '2024-01-01', 80.00);
INSERT INTO project_assignments (proj_id, emp_id, assign_role, assign_start_date, assign_allocation_percent) VALUES (1, 3, 'Developer', '2024-01-15', 100.00);
INSERT INTO project_assignments (proj_id, emp_id, assign_role, assign_start_date, assign_allocation_percent) VALUES (2, 1, 'Senior Developer', '2024-02-15', 75.00);
INSERT INTO project_assignments (proj_id, emp_id, assign_role, assign_start_date, assign_allocation_percent) VALUES (2, 3, 'Junior Developer', '2024-02-15', 100.00);
INSERT INTO tasks (proj_id, assign_id, task_title, task_description, task_status, task_priority, task_due_date, task_estimated_hours) VALUES (1, 1, 'Infrastructure Assessment and Planning', 'Complete audit of current infrastructure and create detailed migration plan with risk analysis', 'in_progress', 'high', '2024-03-15', 80.00);
INSERT INTO tasks (proj_id, assign_id, task_title, task_description, task_status, task_priority, task_due_date, task_estimated_hours) VALUES (1, 2, 'Vendor Selection and Contract Negotiation', 'Evaluate cloud providers and negotiate contracts with best terms and SLA guarantees', 'in_progress', 'high', '2024-02-28', 40.00);
INSERT INTO tasks (proj_id, assign_id, task_title, task_description, task_status, task_priority, task_due_date, task_estimated_hours) VALUES (1, 3, 'Development Environment Setup', 'Configure and test cloud development environments with all required tools', 'todo', 'medium', '2024-04-01', 60.00);
INSERT INTO tasks (proj_id, assign_id, task_title, task_description, task_status, task_priority, task_due_date, task_estimated_hours) VALUES (2, 4, 'UI/UX Design and Prototyping', 'Create high-fidelity prototypes and conduct user testing with focus groups', 'planning', 'high', '2024-04-15', 120.00);
INSERT INTO tasks (proj_id, assign_id, task_title, task_description, task_status, task_priority, task_due_date, task_estimated_hours) VALUES (2, 5, 'Frontend Framework Selection', 'Evaluate and select appropriate frontend framework based on project requirements', 'todo', 'medium', '2024-03-01', 20.00);
INSERT INTO audit_logs (org_id, audit_entity_type, audit_entity_id, audit_action, audit_user_id, audit_change_reason) VALUES (1, 'PROJECT', 1, 'CREATE', 1, 'Initial project creation by system administrator');
INSERT INTO audit_logs (org_id, audit_entity_type, audit_entity_id, audit_action, audit_user_id, audit_change_reason) VALUES (1, 'EMPLOYEE', 1, 'CREATE', 2, 'New employee onboarding process');
INSERT INTO budget_allocations (org_id, dept_id, budget_amount, budget_fiscal_year, budget_category) VALUES (1, 1, 500000.00, 2024, 'Engineering Operations');
INSERT INTO budget_allocations (org_id, dept_id, budget_amount, budget_fiscal_year, budget_category) VALUES (1, 2, 300000.00, 2024, 'Sales Operations');
INSERT INTO budget_allocations (org_id, proj_id, budget_amount, budget_fiscal_year, budget_category) VALUES (1, 1, 850000.00, 2024, 'Cloud Migration Project');
INSERT INTO budget_allocations (org_id, proj_id, budget_amount, budget_fiscal_year, budget_category) VALUES (1, 2, 420000.00, 2024, 'Portal Redesign Project');