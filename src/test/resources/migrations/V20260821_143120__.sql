DROP DATABASE IF EXISTS company_analytics;
CREATE DATABASE company_analytics;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL,
  location VARCHAR(200),
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  budget NUMERIC(14,2) NOT NULL DEFAULT 0,
  headcount_limit INTEGER NOT NULL DEFAULT 50,
  cost_center_code VARCHAR(30)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL,
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  salary NUMERIC(12,2) NOT NULL DEFAULT 0,
  department_id INTEGER,
  manager_id INTEGER,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  phone_number VARCHAR(30),
  emergency_contact VARCHAR(150)
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(200) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
  department_id INTEGER,
  total_budget NUMERIC(14,2) DEFAULT 0,
  risk_level VARCHAR(20) DEFAULT 'LOW',
  client_name VARCHAR(200)
);

CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER,
  task_name VARCHAR(255) NOT NULL,
  description TEXT,
  assigned_to INTEGER,
  due_date DATE,
  priority INTEGER NOT NULL DEFAULT 1,
  completed BOOLEAN NOT NULL DEFAULT FALSE,
  estimated_hours NUMERIC(8,2) DEFAULT 0,
  actual_hours NUMERIC(8,2) DEFAULT 0
);

CREATE TABLE employee_projects (
  employee_id INTEGER NOT NULL,
  project_id INTEGER NOT NULL,
  role_in_project VARCHAR(100),
  hours_allocated NUMERIC(6,2) DEFAULT 0,
  assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
  PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  old_data TEXT,
  new_data TEXT
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE tasks ADD CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE tasks ADD CONSTRAINT fk_tasks_assigned_to FOREIGN KEY (assigned_to) REFERENCES employees(employee_id);
ALTER TABLE employee_projects ADD CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE employee_projects ADD CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES projects(project_id);

COMMIT;

GRANT CONNECT ON DATABASE company_analytics TO app_readonly, app_writer, app_admin;

GRANT USAGE ON SCHEMA public TO app_readonly, app_writer, app_admin;

GRANT SELECT ON departments, employees, projects, tasks, employee_projects, audit_log TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks, employee_projects TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;

GRANT ALL PRIVILEGES ON departments, employees, projects, tasks, employee_projects, audit_log TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer, app_admin;

COMMIT;

DROP DATABASE IF EXISTS reporting_db;
CREATE DATABASE reporting_db;

DROP TABLE IF EXISTS monthly_reports;
DROP TABLE IF EXISTS report_categories;

CREATE TABLE report_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(150) NOT NULL,
  description TEXT,
  is_archived BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE monthly_reports (
  report_id SERIAL PRIMARY KEY,
  category_id INTEGER,
  report_month DATE NOT NULL,
  generated_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
  total_revenue NUMERIC(14,2) DEFAULT 0,
  total_expenses NUMERIC(14,2) DEFAULT 0,
  net_profit NUMERIC(14,2) DEFAULT 0,
  approved BOOLEAN NOT NULL DEFAULT FALSE,
  notes TEXT
);

ALTER TABLE monthly_reports ADD CONSTRAINT fk_reports_category FOREIGN KEY (category_id) REFERENCES report_categories(category_id);

GRANT CONNECT ON DATABASE reporting_db TO app_readonly, app_writer, app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly, app_writer, app_admin;
GRANT SELECT ON report_categories, monthly_reports TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON report_categories, monthly_reports TO app_writer;
GRANT ALL PRIVILEGES ON report_categories, monthly_reports TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer, app_admin;

COMMIT;