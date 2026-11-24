DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS read_only_user;
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS project_resources CASCADE;
DROP TABLE IF EXISTS employee_assignments CASCADE;
DROP TABLE IF EXISTS project_milestones CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS company_info CASCADE;

CREATE TABLE company_info (
  company_id SERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  registration_number VARCHAR(50) NOT NULL UNIQUE,
  founded_year INTEGER NOT NULL,
  headquarters_address TEXT NOT NULL,
  phone_number VARCHAR(20) NOT NULL,
  email_address VARCHAR(255) NOT NULL,
  website_url VARCHAR(255),
  total_employees INTEGER DEFAULT 0,
  annual_revenue NUMERIC(15, 2),
  currency_code CHAR(3) DEFAULT 'USD',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company_info(company_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(10) UNIQUE NOT NULL,
  manager_name VARCHAR(255),
  floor_number INTEGER,
  location_description TEXT,
  budget_allocation NUMERIC(12, 2),
  headcount_limit INTEGER,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  employee_number VARCHAR(20) UNIQUE NOT NULL,
  hire_date DATE NOT NULL,
  employment_type VARCHAR(50),
  job_title VARCHAR(150),
  salary_amount NUMERIC(10, 2),
  manager_id INTEGER REFERENCES employees(employee_id),
  emergency_contact_name VARCHAR(255),
  emergency_contact_phone VARCHAR(20),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company_info(company_id),
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(20) UNIQUE NOT NULL,
  description TEXT,
  start_date DATE NOT NULL,
  planned_end_date DATE NOT NULL,
  actual_end_date DATE,
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  budget_amount NUMERIC(15, 2),
  department_lead_id INTEGER REFERENCES employees(employee_id),
  priority_level VARCHAR(20),
  client_name VARCHAR(255),
  is_confidential BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  role_on_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2),
  is_assignment_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE project_milestones (
  milestone_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  milestone_name VARCHAR(255) NOT NULL,
  milestone_description TEXT,
  planned_completion_date DATE NOT NULL,
  actual_completion_date DATE,
  milestone_status VARCHAR(50) DEFAULT 'PENDING',
  completion_percentage NUMERIC(5, 2) DEFAULT 0,
  responsible_employee_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_resources (
  resource_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  quantity_required NUMERIC(10, 2),
  unit_cost NUMERIC(12, 2),
  total_cost NUMERIC(15, 2),
  procurement_status VARCHAR(50) DEFAULT 'PENDING',
  assigned_employee_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  budget_year INTEGER NOT NULL,
  budget_quarter VARCHAR(5),
  allocated_amount NUMERIC(15, 2) NOT NULL,
  spent_amount NUMERIC(15, 2) DEFAULT 0,
  committed_amount NUMERIC(15, 2) DEFAULT 0,
  available_amount NUMERIC(15, 2),
  approval_status VARCHAR(50) DEFAULT 'PENDING',
  approver_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, budget_year, budget_quarter)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_role VARCHAR(50) NOT NULL,
  resource_name VARCHAR(100) NOT NULL,
  can_read BOOLEAN DEFAULT FALSE,
  can_write BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  can_modify_permissions BOOLEAN DEFAULT FALSE,
  effective_from_date DATE DEFAULT CURRENT_DATE,
  effective_until_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_role, resource_name)
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  action_performed VARCHAR(500) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50),
  session_id VARCHAR(100),
  is_successful BOOLEAN DEFAULT TRUE,
  error_message TEXT,
  indexed_date DATE DEFAULT CURRENT_DATE
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_employee_number ON employees(employee_number);
CREATE INDEX idx_projects_company_id ON projects(company_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_assignments_employee_id ON employee_assignments(employee_id);
CREATE INDEX idx_assignments_project_id ON employee_assignments(project_id);
CREATE INDEX idx_milestones_project_id ON project_milestones(project_id);
CREATE INDEX idx_milestones_status ON project_milestones(milestone_status);
CREATE INDEX idx_resources_project_id ON project_resources(project_id);
CREATE INDEX idx_dept_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_dept_budgets_year_quarter ON department_budgets(budget_year, budget_quarter);
CREATE INDEX idx_audit_logs_username ON audit_logs(username);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_permissions_role ON user_permissions(user_role);

GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT CONNECT ON DATABASE complex_migration_db TO read_only_user;
GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

GRANT ALL PRIVILEGES ON DATABASE complex_migration_db TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO company_info (company_name, registration_number, founded_year, headquarters_address, phone_number, email_address, website_url, total_employees, annual_revenue, currency_code) VALUES ('TechCorp Industries', 'REG-2024-001', 2010, '123 Innovation Drive, Tech City, TC 12345', '+1-555-0123', 'info@techcorp.com', 'https://www.techcorp.com', 150, 50000000.00, 'USD');

INSERT INTO departments (company_id, department_name, department_code, manager_name, floor_number, location_description, budget_allocation, headcount_limit, is_active) VALUES (1, 'Engineering', 'ENG', 'John Smith', 3, 'Third Floor East Wing', 2500000.00, 50, TRUE);

INSERT INTO departments (company_id, department_name, department_code, manager_name, floor_number, location_description, budget_allocation, headcount_limit, is_active) VALUES (1, 'Sales and Marketing', 'SAM', 'Sarah Johnson', 2, 'Second Floor Main Building', 1500000.00, 35, TRUE);

INSERT INTO departments (company_id, department_name, department_code, manager_name, floor_number, location_description, budget_allocation, headcount_limit, is_active) VALUES (1, 'Human Resources', 'HRS', 'Patricia Williams', 1, 'First Floor Administrative', 800000.00, 15, TRUE);

INSERT INTO employees (department_id, first_name, last_name, email_address, phone_number, employee_number, hire_date, employment_type, job_title, salary_amount, is_active) VALUES (1, 'Michael', 'Brown', 'michael.brown@techcorp.com', '+1-555-0201', 'EMP001', '2015-06-15', 'FULL_TIME', 'Senior Software Engineer', 120000.00, TRUE);

INSERT INTO employees (department_id, first_name, last_name, email_address, phone_number, employee_number, hire_date, employment_type, job_title, salary_amount, is_active) VALUES (1, 'Emily', 'Davis', 'emily.davis@techcorp.com', '+1-555-0202', 'EMP002', '2018-03-20', 'FULL_TIME', 'Software Engineer', 95000.00, TRUE);

INSERT INTO projects (company_id, project_name, project_code, description, start_date, planned_end_date, project_status, budget_amount, priority_level, client_name, is_confidential) VALUES (1, 'Cloud Migration Initiative', 'PRJ001', 'Migrate legacy systems to cloud infrastructure', '2024-01-15', '2024-12-31', 'IN_PROGRESS', 500000.00, 'HIGH', 'Internal', FALSE);

INSERT INTO user_permissions (user_role, resource_name, can_read, can_write, can_delete, can_execute, can_modify_permissions) VALUES ('app_user', 'employees', TRUE, TRUE, FALSE, FALSE, FALSE);

INSERT INTO user_permissions (user_role, resource_name, can_read, can_write, can_delete, can_execute, can_modify_permissions) VALUES ('app_user', 'projects', TRUE, TRUE, FALSE, FALSE, FALSE);

INSERT INTO user_permissions (user_role, resource_name, can_read, can_write, can_delete, can_execute, can_modify_permissions) VALUES ('read_only_user', 'employees', TRUE, FALSE, FALSE, FALSE, FALSE);

INSERT INTO user_permissions (user_role, resource_name, can_read, can_write, can_delete, can_execute, can_modify_permissions) VALUES ('read_only_user', 'projects', TRUE, FALSE, FALSE, FALSE, FALSE);

INSERT INTO user_permissions (user_role, resource_name, can_read, can_write, can_delete, can_execute, can_modify_permissions) VALUES ('admin_user', 'all_resources', TRUE, TRUE, TRUE, TRUE, TRUE);

INSERT INTO audit_logs (username, action_performed, table_name, record_id, new_values, is_successful) VALUES ('app_user', 'INSERT', 'company_info', 1, 'TechCorp Industries created', TRUE);

INSERT INTO audit_logs (username, action_performed, table_name, record_id, new_values, is_successful) VALUES ('app_user', 'INSERT', 'departments', 1, 'Engineering department created', TRUE);

INSERT INTO audit_logs (username, action_performed, table_name, record_id, new_values, is_successful) VALUES ('app_user', 'INSERT', 'employees', 1, 'Michael Brown hired as Senior Software Engineer', TRUE);