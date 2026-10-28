DROP TABLE IF EXISTS employee_audit CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS employee_certifications CASCADE;
DROP TABLE IF EXISTS employee_performance CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  location VARCHAR(255) NOT NULL,
  established_date DATE NOT NULL,
  budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation > 0),
  manager_contact_email VARCHAR(255),
  department_description TEXT,
  active_status BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  manager_id INTEGER REFERENCES employees(employee_id),
  job_title VARCHAR(150) NOT NULL,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  years_of_experience INTEGER CHECK (years_of_experience >= 0),
  background_summary TEXT,
  skills_list VARCHAR(500),
  emergency_contact_name VARCHAR(150),
  emergency_contact_phone VARCHAR(20),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  modified_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(300) NOT NULL,
  project_code VARCHAR(20) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_lead_id INTEGER NOT NULL REFERENCES employees(employee_id),
  start_date DATE NOT NULL,
  expected_end_date DATE NOT NULL,
  actual_end_date DATE,
  total_budget NUMERIC(15, 2) NOT NULL CHECK (total_budget > 0),
  spent_amount NUMERIC(15, 2) NOT NULL DEFAULT 0 CHECK (spent_amount >= 0),
  project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
  priority_level VARCHAR(20),
  detailed_description TEXT,
  business_objective TEXT,
  success_criteria TEXT,
  risk_assessment TEXT,
  stakeholder_list VARCHAR(500),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  modified_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK (expected_end_date > start_date)
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(300) NOT NULL,
  task_description TEXT,
  assigned_employee_id INTEGER REFERENCES employees(employee_id),
  task_status VARCHAR(50) NOT NULL DEFAULT 'TODO',
  priority VARCHAR(20),
  start_date DATE NOT NULL,
  due_date DATE NOT NULL,
  completion_date DATE,
  estimated_hours NUMERIC(8, 2) CHECK (estimated_hours > 0),
  actual_hours NUMERIC(8, 2) CHECK (actual_hours >= 0),
  task_dependencies VARCHAR(500),
  completion_notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  modified_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK (due_date >= start_date)
);

CREATE TABLE employee_performance (
  performance_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  evaluation_period_start DATE NOT NULL,
  evaluation_period_end DATE NOT NULL,
  overall_rating NUMERIC(3, 2) CHECK (overall_rating >= 1 AND overall_rating <= 5),
  technical_skills_score NUMERIC(3, 2) CHECK (technical_skills_score >= 1 AND technical_skills_score <= 5),
  communication_score NUMERIC(3, 2) CHECK (communication_score >= 1 AND communication_score <= 5),
  teamwork_score NUMERIC(3, 2) CHECK (teamwork_score >= 1 AND teamwork_score <= 5),
  leadership_score NUMERIC(3, 2) CHECK (leadership_score >= 1 AND leadership_score <= 5),
  initiative_score NUMERIC(3, 2) CHECK (initiative_score >= 1 AND initiative_score <= 5),
  evaluator_id INTEGER REFERENCES employees(employee_id),
  detailed_feedback TEXT,
  strengths_identified TEXT,
  areas_for_improvement TEXT,
  development_plan TEXT,
  performance_status VARCHAR(50),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  modified_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK (evaluation_period_end > evaluation_period_start)
);

CREATE TABLE employee_certifications (
  certification_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  certification_name VARCHAR(255) NOT NULL,
  issuing_organization VARCHAR(255),
  issue_date DATE NOT NULL,
  expiration_date DATE,
  certification_level VARCHAR(100),
  verification_number VARCHAR(100),
  certification_url VARCHAR(500),
  renewal_required BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  modified_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK (expiration_date IS NULL OR expiration_date > issue_date)
);

CREATE TABLE department_budget (
  budget_record_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  quarterly_allocation_q1 NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (quarterly_allocation_q1 >= 0),
  quarterly_allocation_q2 NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (quarterly_allocation_q2 >= 0),
  quarterly_allocation_q3 NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (quarterly_allocation_q3 >= 0),
  quarterly_allocation_q4 NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (quarterly_allocation_q4 >= 0),
  annual_total_budget NUMERIC(15, 2) GENERATED ALWAYS AS (quarterly_allocation_q1 + quarterly_allocation_q2 + quarterly_allocation_q3 + quarterly_allocation_q4) STORED,
  budget_status VARCHAR(50) NOT NULL DEFAULT 'DRAFT',
  approver_id INTEGER REFERENCES employees(employee_id),
  approval_date TIMESTAMP,
  budget_notes TEXT,
  contingency_percentage NUMERIC(5, 2) DEFAULT 5.00 CHECK (contingency_percentage >= 0),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  modified_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);

CREATE TABLE employee_audit (
  audit_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  audit_action VARCHAR(50) NOT NULL,
  action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  changed_field_name VARCHAR(255),
  old_value TEXT,
  new_value TEXT,
  changed_by_user_name VARCHAR(255),
  ip_address_of_change VARCHAR(45),
  audit_notes TEXT,
  audit_category VARCHAR(100)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead ON projects(project_lead_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_employee_id);
CREATE INDEX idx_project_tasks_status ON project_tasks(task_status);
CREATE INDEX idx_performance_employee ON employee_performance(employee_id);
CREATE INDEX idx_performance_evaluator ON employee_performance(evaluator_id);
CREATE INDEX idx_certifications_employee ON employee_certifications(employee_id);
CREATE INDEX idx_budget_department ON department_budget(department_id);
CREATE INDEX idx_budget_fiscal_year ON department_budget(fiscal_year);
CREATE INDEX idx_audit_employee ON employee_audit(employee_id);
CREATE INDEX idx_audit_action ON employee_audit(audit_action);
CREATE INDEX idx_audit_timestamp ON employee_audit(action_timestamp);

GRANT USAGE ON SCHEMA public TO migration_admin, data_analyst, project_manager;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employees, departments, projects, project_tasks TO project_manager;
GRANT SELECT ON employees, departments, projects, project_tasks, employee_performance, employee_certifications, department_budget TO data_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin, project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO migration_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO project_manager;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO data_analyst;