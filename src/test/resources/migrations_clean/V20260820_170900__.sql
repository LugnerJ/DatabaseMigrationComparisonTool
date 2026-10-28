DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;

DROP TABLE IF EXISTS employee_audit_logs;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_certifications;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_offices;

CREATE TABLE company_offices (
  office_id SERIAL PRIMARY KEY,
  office_name VARCHAR(255) NOT NULL UNIQUE,
  city VARCHAR(100) NOT NULL,
  country VARCHAR(100) NOT NULL,
  postal_code VARCHAR(20),
  street_address VARCHAR(255),
  phone_number VARCHAR(20),
  email_contact VARCHAR(255),
  established_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  total_capacity INTEGER CHECK (total_capacity > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  office_id INTEGER NOT NULL REFERENCES company_offices(office_id),
  manager_email VARCHAR(255),
  budget_year INTEGER,
  is_operational BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  termination_date DATE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  office_id INTEGER NOT NULL REFERENCES company_offices(office_id),
  job_title VARCHAR(150),
  salary_amount NUMERIC(12, 2) CHECK (salary_amount > 0),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  emergency_contact_name VARCHAR(255),
  emergency_contact_phone VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget_allocated NUMERIC(15, 2) CHECK (budget_allocated >= 0),
  status VARCHAR(50) DEFAULT 'PLANNING',
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  lead_employee_id INTEGER REFERENCES employees(employee_id),
  priority_level VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(150),
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE employee_certifications (
  certification_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  certification_name VARCHAR(255) NOT NULL,
  issuing_organization VARCHAR(255),
  issue_date DATE NOT NULL,
  expiration_date DATE,
  certificate_number VARCHAR(100),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  total_budget NUMERIC(15, 2) CHECK (total_budget > 0),
  spent_amount NUMERIC(15, 2) DEFAULT 0 CHECK (spent_amount >= 0),
  budget_status VARCHAR(50) DEFAULT 'PLANNED',
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);

CREATE TABLE employee_audit_logs (
  audit_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  action_type VARCHAR(50) NOT NULL,
  action_description TEXT,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  audit_status VARCHAR(50) DEFAULT 'RECORDED'
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_office ON employees(office_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_departments_office ON departments(office_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead_employee ON projects(lead_employee_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_certifications_employee ON employee_certifications(employee_id);
CREATE INDEX idx_certifications_active ON employee_certifications(is_active);
CREATE INDEX idx_department_budgets_department ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_audit_logs_employee ON employee_audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON employee_audit_logs(change_timestamp);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON company_offices, departments, employees, projects, project_assignments, employee_certifications, department_budgets TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON company_offices, departments, employees, projects, project_assignments, employee_certifications, department_budgets, employee_audit_logs TO app_readonly;

INSERT INTO company_offices (office_name, city, country, postal_code, street_address, phone_number, email_contact, established_date, is_active, total_capacity) VALUES ('Headquarters New York', 'New York', 'United States', '10001', '350 Fifth Avenue', '+1-212-555-0100', 'ny-office@company.com', '2015-03-15', TRUE, 500);
INSERT INTO company_offices (office_name, city, country, postal_code, street_address, phone_number, email_contact, established_date, is_active, total_capacity) VALUES ('European Hub London', 'London', 'United Kingdom', 'SW1A 1AA', '123 Westminster Palace Road', '+44-20-7946-0958', 'london-office@company.com', '2016-07-22', TRUE, 350);
INSERT INTO company_offices (office_name, city, country, postal_code, street_address, phone_number, email_contact, established_date, is_active, total_capacity) VALUES ('Asia Pacific Singapore', 'Singapore', 'Singapore', '018956', '1 Raffles Place', '+65-6336-8605', 'singapore-office@company.com', '2017-11-10', TRUE, 300);

INSERT INTO departments (department_name, description, office_id, manager_email, budget_year, is_operational) VALUES ('Software Engineering', 'Core development and infrastructure team', 1, 'engineering-manager@company.com', 2024, TRUE);
INSERT INTO departments (department_name, description, office_id, manager_email, budget_year, is_operational) VALUES ('Product Management', 'Product strategy and roadmap planning', 1, 'product-manager@company.com', 2024, TRUE);
INSERT INTO departments (department_name, description, office_id, manager_email, budget_year, is_operational) VALUES ('Quality Assurance', 'Testing and quality assurance operations', 2, 'qa-manager@company.com', 2024, TRUE);
INSERT INTO departments (department_name, description, office_id, manager_email, budget_year, is_operational) VALUES ('Human Resources', 'Recruitment and employee relations', 1, 'hr-manager@company.com', 2024, TRUE);

INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, termination_date, department_id, office_id, job_title, salary_amount, employment_status, emergency_contact_name, emergency_contact_phone) VALUES ('John', 'Anderson', 'john.anderson@company.com', '+1-212-555-0101', '2018-05-10', NULL, 1, 1, 'Senior Software Engineer', 150000.00, 'ACTIVE', 'Jane Anderson', '+1-212-555-0102');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, termination_date, department_id, office_id, job_title, salary_amount, employment_status, emergency_contact_name, emergency_contact_phone) VALUES ('Sarah', 'Mitchell', 'sarah.mitchell@company.com', '+1-212-555-0103', '2019-08-15', NULL, 1, 1, 'Full Stack Developer', 125000.00, 'ACTIVE', 'Robert Mitchell', '+1-212-555-0104');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, termination_date, department_id, office_id, job_title, salary_amount, employment_status, emergency_contact_name, emergency_contact_phone) VALUES ('Michael', 'Chen', 'michael.chen@company.com', '+44-20-7946-0959', '2020-02-01', NULL, 3, 2, 'QA Lead', 115000.00, 'ACTIVE', 'Lisa Chen', '+44-20-7946-0960');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, termination_date, department_id, office_id, job_title, salary_amount, employment_status, emergency_contact_name, emergency_contact_phone) VALUES ('Emily', 'Rodriguez', 'emily.rodriguez@company.com', '+1-212-555-0105', '2021-03-20', NULL, 2, 1, 'Product Manager', 140000.00, 'ACTIVE', 'Carlos Rodriguez', '+1-212-555-0106');

INSERT INTO projects (project_name, project_description, start_date, end_date, budget_allocated, status, department_id, lead_employee_id, priority_level) VALUES ('Cloud Migration Initiative', 'Migration of legacy systems to cloud infrastructure', '2024-01-15', '2024-12-31', 500000.00, 'IN_PROGRESS', 1, 1, 'HIGH');
INSERT INTO projects (project_name, project_description, start_date, end_date, budget_allocated, status, department_id, lead_employee_id, priority_level) VALUES ('Mobile App Development', 'Development of cross-platform mobile application', '2024-02-01', '2024-11-30', 350000.00, 'IN_PROGRESS', 1, 2, 'HIGH');
INSERT INTO projects (project_name, project_description, start_date, end_date, budget_allocated, status, department_id, lead_employee_id, priority_level) VALUES ('Quality Assurance Automation Framework', 'Implementation of automated testing framework', '2024-03-01', '2024-09-30', 200000.00, 'PLANNING', 3, 3, 'MEDIUM');

INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, start_date, end_date) VALUES (1, 1, 'Technical Lead', 80.00, '2024-01-15', '2024-12-31');
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, start_date, end_date) VALUES (1, 2, 'Backend Developer', 60.00, '2024-01-15', '2024-12-31');
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, start_date, end_date) VALUES (2, 2, 'Lead Developer', 100.00, '2024-02-01', '2024-11-30');
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, start_date, end_date) VALUES (3, 3, 'Framework Architect', 75.00, '2024-03-01', '2024-09-30');

INSERT INTO employee_certifications (employee_id, certification_name, issuing_organization, issue_date, expiration_date, certificate_number, is_active) VALUES (1, 'AWS Certified Solutions Architect', 'Amazon Web Services', '2022-06-15', '2025-06-15', 'AWS-SA-2022-001', TRUE);
INSERT INTO employee_certifications (employee_id, certification_name, issuing_organization, issue_date, expiration_date, certificate_number, is_active) VALUES (1, 'Kubernetes Administrator Certification', 'Linux Foundation', '2023-03-20', '2026-03-20', 'CKA-2023-001', TRUE);
INSERT INTO employee_certifications (employee_id, certification_name, issuing_organization, issue_date, expiration_date, certificate_number, is_active) VALUES (2, 'Oracle Certified Associate Java Programmer', 'Oracle Corporation', '2021-09-10', '2024-09-10', 'OCAJP-2021-001', FALSE);
INSERT INTO employee_certifications (employee_id, certification_name, issuing_organization, issue_date, expiration_date, certificate_number, is_active) VALUES (3, 'ISTQB Certified Tester', 'International Software Testing Qualifications Board', '2023-01-15', '2025-01-15', 'ISTQB-2023-001', TRUE);

INSERT INTO department_budgets (department_id, fiscal_year, total_budget, spent_amount, budget_status) VALUES (1, 2024, 2000000.00, 1500000.00, 'IN_PROGRESS');
INSERT INTO department_budgets (department_id, fiscal_year, total_budget, spent_amount, budget_status) VALUES (2, 2024, 800000.00, 450000.00, 'IN_PROGRESS');
INSERT INTO department_budgets (department_id, fiscal_year, total_budget, spent_amount, budget_status) VALUES (3, 2024, 600000.00, 350000.00, 'IN_PROGRESS');
INSERT INTO department_budgets (department_id, fiscal_year, total_budget, spent_amount, budget_status) VALUES (4, 2024, 500000.00, 200000.00, 'IN_PROGRESS');