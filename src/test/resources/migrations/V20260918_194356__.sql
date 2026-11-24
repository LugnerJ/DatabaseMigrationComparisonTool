DROP TABLE IF EXISTS user_activity_logs CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS project_milestones CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  location VARCHAR(255) NOT NULL,
  established_date DATE NOT NULL,
  budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation > 0),
  manager_contact_email VARCHAR(255),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  planned_end_date DATE NOT NULL,
  actual_end_date DATE,
  budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
  status VARCHAR(50) DEFAULT 'PLANNING',
  project_lead_id INTEGER NOT NULL REFERENCES employees(employee_id),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  priority_level VARCHAR(50) DEFAULT 'MEDIUM',
  resource_allocation NUMERIC(5, 2) DEFAULT 100.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
  milestone_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  milestone_name VARCHAR(255) NOT NULL,
  milestone_description TEXT,
  target_date DATE NOT NULL,
  completion_date DATE,
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00 CHECK (completion_percentage >= 0 AND completion_percentage <= 100),
  is_critical BOOLEAN DEFAULT FALSE,
  assigned_team_member_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role_on_project VARCHAR(150) NOT NULL,
  allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  start_assignment_date DATE NOT NULL,
  end_assignment_date DATE,
  assignment_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (employee_id, project_id)
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(15, 2) NOT NULL CHECK (allocated_amount > 0),
  spent_amount NUMERIC(15, 2) DEFAULT 0.00 CHECK (spent_amount >= 0),
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_amount - spent_amount) STORED,
  budget_category VARCHAR(150) NOT NULL,
  notes TEXT,
  approval_status VARCHAR(50) DEFAULT 'PENDING',
  approved_by_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_activity_logs (
  log_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  activity_type VARCHAR(100) NOT NULL,
  activity_description TEXT NOT NULL,
  ip_address VARCHAR(45),
  user_agent VARCHAR(500),
  affected_table_name VARCHAR(100),
  affected_record_id INTEGER,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_action BOOLEAN DEFAULT FALSE,
  severity_level VARCHAR(50) DEFAULT 'INFO'
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead ON projects(project_lead_id);
CREATE INDEX idx_project_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_employee_projects_employee ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project ON employee_projects(project_id);
CREATE INDEX idx_department_budgets_department ON department_budgets(department_id);
CREATE INDEX idx_user_activity_logs_employee ON user_activity_logs(employee_id);
CREATE INDEX idx_user_activity_logs_timestamp ON user_activity_logs(action_timestamp);

CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO analytics_user, project_manager_user, readonly_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_milestones TO readonly_user;
GRANT SELECT ON employee_projects TO readonly_user;
GRANT SELECT ON department_budgets TO readonly_user;
GRANT SELECT ON user_activity_logs TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO project_manager_user;

GRANT SELECT, INSERT ON user_activity_logs TO project_manager_user;

GRANT SELECT ON departments TO analytics_user;
GRANT SELECT ON employees TO analytics_user;
GRANT SELECT ON projects TO analytics_user;
GRANT SELECT ON project_milestones TO analytics_user;
GRANT SELECT ON employee_projects TO analytics_user;
GRANT SELECT ON department_budgets TO analytics_user;
GRANT SELECT ON user_activity_logs TO analytics_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE project_milestones_milestone_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_assignment_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_budget_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE user_activity_logs_log_id_seq TO project_manager_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO analytics_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO analytics_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO analytics_user;
GRANT USAGE, SELECT ON SEQUENCE project_milestones_milestone_id_seq TO analytics_user;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_assignment_id_seq TO analytics_user;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_budget_id_seq TO analytics_user;
GRANT USAGE, SELECT ON SEQUENCE user_activity_logs_log_id_seq TO analytics_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE project_milestones_milestone_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_assignment_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_budget_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE user_activity_logs_log_id_seq TO readonly_user;

REVOKE DELETE ON departments FROM project_manager_user;
REVOKE DELETE ON employees FROM project_manager_user;
REVOKE DELETE ON projects FROM project_manager_user;
REVOKE DELETE ON project_milestones FROM project_manager_user;
REVOKE DELETE ON employee_projects FROM project_manager_user;
REVOKE DELETE ON department_budgets FROM project_manager_user;

REVOKE ALL ON departments FROM analytics_user;
REVOKE ALL ON employees FROM analytics_user;
REVOKE ALL ON projects FROM analytics_user;
REVOKE ALL ON project_milestones FROM analytics_user;
REVOKE ALL ON employee_projects FROM analytics_user;
REVOKE ALL ON department_budgets FROM analytics_user;
REVOKE ALL ON user_activity_logs FROM analytics_user;
GRANT SELECT ON departments TO analytics_user;
GRANT SELECT ON employees TO analytics_user;
GRANT SELECT ON projects TO analytics_user;
GRANT SELECT ON project_milestones TO analytics_user;
GRANT SELECT ON employee_projects TO analytics_user;
GRANT SELECT ON department_budgets TO analytics_user;
GRANT SELECT ON user_activity_logs TO analytics_user;

REVOKE ALL ON departments FROM readonly_user;
REVOKE ALL ON employees FROM readonly_user;
REVOKE ALL ON projects FROM readonly_user;
REVOKE ALL ON project_milestones FROM readonly_user;
REVOKE ALL ON employee_projects FROM readonly_user;
REVOKE ALL ON department_budgets FROM readonly_user;
REVOKE ALL ON user_activity_logs FROM readonly_user;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_milestones TO readonly_user;
GRANT SELECT ON employee_projects TO readonly_user;
GRANT SELECT ON department_budgets TO readonly_user;
GRANT SELECT ON user_activity_logs TO readonly_user;