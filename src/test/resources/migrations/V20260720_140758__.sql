DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS organization_settings;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;

CREATE TABLE organizations (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  industry VARCHAR(100),
  country VARCHAR(100),
  founded_year INTEGER,
  employee_count INTEGER DEFAULT 0,
  annual_revenue NUMERIC(15, 2),
  website VARCHAR(255),
  contact_email VARCHAR(255) NOT NULL,
  phone_number VARCHAR(20),
  headquarters_address TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  name VARCHAR(255) NOT NULL,
  head_name VARCHAR(255),
  budget_allocation NUMERIC(12, 2),
  employee_count INTEGER DEFAULT 0,
  location VARCHAR(255),
  description TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  department_id INTEGER NOT NULL REFERENCES departments(id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  job_title VARCHAR(150),
  employment_type VARCHAR(50),
  salary NUMERIC(12, 2),
  hire_date DATE,
  birth_date DATE,
  address TEXT,
  city VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  is_active BOOLEAN DEFAULT TRUE,
  manager_id INTEGER REFERENCES employees(id),
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  department_id INTEGER NOT NULL REFERENCES departments(id),
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) UNIQUE,
  description TEXT,
  project_status VARCHAR(50),
  budget NUMERIC(12, 2),
  allocated_budget NUMERIC(12, 2),
  start_date DATE,
  expected_end_date DATE,
  actual_end_date DATE,
  project_manager_id INTEGER REFERENCES employees(id),
  priority_level VARCHAR(50),
  is_archived BOOLEAN DEFAULT FALSE,
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
  id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50),
  priority_level VARCHAR(50),
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  start_date DATE,
  due_date DATE,
  completion_date DATE,
  assignment_notes TEXT,
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
  id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  milestone_name VARCHAR(255) NOT NULL,
  milestone_description TEXT,
  target_date DATE,
  actual_completion_date DATE,
  completion_percentage NUMERIC(5, 2),
  milestone_status VARCHAR(50),
  deliverables TEXT,
  responsible_employee_id INTEGER REFERENCES employees(id),
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  review_period_start DATE,
  review_period_end DATE,
  overall_rating NUMERIC(3, 1),
  technical_skills_rating NUMERIC(3, 1),
  communication_rating NUMERIC(3, 1),
  leadership_rating NUMERIC(3, 1),
  productivity_rating NUMERIC(3, 1),
  teamwork_rating NUMERIC(3, 1),
  attendance_rating NUMERIC(3, 1),
  strengths TEXT,
  areas_for_improvement TEXT,
  reviewer_id INTEGER REFERENCES employees(id),
  performance_comments TEXT,
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  fiscal_year INTEGER,
  allocated_budget NUMERIC(12, 2),
  spent_budget NUMERIC(12, 2),
  remaining_budget NUMERIC(12, 2),
  budget_notes TEXT,
  approved_date DATE,
  approved_by_id INTEGER REFERENCES employees(id),
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  assignment_date DATE,
  end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  assigned_by_id INTEGER REFERENCES employees(id),
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  permission_name VARCHAR(100) NOT NULL,
  permission_description TEXT,
  module_name VARCHAR(100),
  access_level VARCHAR(50),
  grant_date DATE,
  revoke_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  granted_by_id INTEGER REFERENCES employees(id),
  creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER,
  employee_id INTEGER REFERENCES employees(id),
  old_values TEXT,
  new_values TEXT,
  change_reason TEXT,
  ip_address VARCHAR(45),
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  session_id VARCHAR(255)
);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT CREATE ON SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budgets TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO app_user;
GRANT SELECT, INSERT ON employee_performance TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO app_user;
GRANT SELECT, INSERT ON role_assignments TO app_user;
GRANT SELECT, INSERT ON user_permissions TO app_user;
GRANT INSERT ON audit_logs TO app_user;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON task_assignments TO app_readonly;
GRANT SELECT ON project_milestones TO app_readonly;
GRANT SELECT ON employee_performance TO app_readonly;
GRANT SELECT ON department_budgets TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE task_assignments_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE project_milestones_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE employee_performance_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE task_assignments_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE project_milestones_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employee_performance_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO app_user;

ALTER TABLE organizations OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE task_assignments OWNER TO app_admin;
ALTER TABLE project_milestones OWNER TO app_admin;
ALTER TABLE employee_performance OWNER TO app_admin;
ALTER TABLE department_budgets OWNER TO app_admin;
ALTER TABLE role_assignments OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

CREATE INDEX idx_organizations_name ON organizations(name);
CREATE INDEX idx_organizations_is_active ON organizations(is_active);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_departments_is_active ON departments(is_active);
CREATE INDEX idx_employees_organization_id ON employees(organization_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_projects_organization_id ON projects(organization_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_projects_archived ON projects(is_archived);
CREATE INDEX idx_task_assignments_project_id ON task_assignments(project_id);
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);
CREATE INDEX idx_task_assignments_status ON task_assignments(task_status);
CREATE INDEX idx_project_milestones_project_id ON project_milestones(project_id);
CREATE INDEX idx_employee_performance_employee_id ON employee_performance(employee_id);
CREATE INDEX idx_department_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_timestamp ON audit_logs(operation_timestamp);