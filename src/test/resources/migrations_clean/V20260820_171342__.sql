DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_description TEXT,
  founded_date DATE NOT NULL,
  headquarters_location VARCHAR(255),
  employee_count INTEGER CHECK (employee_count >= 0),
  annual_revenue NUMERIC(15, 2),
  is_public BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) UNIQUE NOT NULL,
  budget NUMERIC(12, 2) CHECK (budget > 0),
  manager_email VARCHAR(255),
  established_year INTEGER CHECK (established_year >= 1900 AND established_year <= EXTRACT(YEAR FROM CURRENT_DATE)::INTEGER),
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(organization_id, department_name)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL CHECK (hire_date <= CURRENT_DATE),
  salary NUMERIC(10, 2) CHECK (salary > 0),
  employment_status VARCHAR(50) CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
  is_manager BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE CHECK (end_date >= start_date),
  budget NUMERIC(15, 2) CHECK (budget >= 0),
  status VARCHAR(50) CHECK (status IN ('PLANNING', 'ACTIVE', 'SUSPENDED', 'COMPLETED', 'CANCELLED')),
  priority_level VARCHAR(20) CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  lead_employee_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_assigned VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE CHECK (end_date >= start_date),
  is_lead BOOLEAN DEFAULT FALSE,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
  review_date DATE NOT NULL DEFAULT CURRENT_DATE,
  overall_rating NUMERIC(3, 2) CHECK (overall_rating >= 1 AND overall_rating <= 5),
  communication_score NUMERIC(3, 2) CHECK (communication_score >= 1 AND communication_score <= 5),
  technical_score NUMERIC(3, 2) CHECK (technical_score >= 1 AND technical_score <= 5),
  teamwork_score NUMERIC(3, 2) CHECK (teamwork_score >= 1 AND teamwork_score <= 5),
  comments TEXT,
  is_confidential BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  action_performed VARCHAR(50) CHECK (action_performed IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT')),
  performed_by VARCHAR(255),
  timestamp_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45)
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) UNIQUE NOT NULL,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO permissions (permission_name, permission_description, resource_type) VALUES
('READ_EMPLOYEES', 'Permission to read employee records', 'employees'),
('WRITE_EMPLOYEES', 'Permission to create and modify employee records', 'employees'),
('DELETE_EMPLOYEES', 'Permission to delete employee records', 'employees'),
('READ_PROJECTS', 'Permission to read project details', 'projects'),
('WRITE_PROJECTS', 'Permission to create and modify projects', 'projects'),
('DELETE_PROJECTS', 'Permission to delete projects', 'projects'),
('READ_REVIEWS', 'Permission to read performance reviews', 'performance_reviews'),
('WRITE_REVIEWS', 'Permission to create and submit reviews', 'performance_reviews'),
('READ_AUDIT', 'Permission to access audit logs', 'audit_logs');

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  UNIQUE(role_name, permission_id)
);

INSERT INTO role_permissions (role_name, permission_id) VALUES
('admin', 1), ('admin', 2), ('admin', 3), ('admin', 4), ('admin', 5), ('admin', 6), ('admin', 7), ('admin', 8), ('admin', 9),
('manager', 1), ('manager', 2), ('manager', 4), ('manager', 5), ('manager', 7), ('manager', 8),
('employee', 1), ('employee', 4), ('employee', 7);

DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS employee_user;
DROP USER IF EXISTS auditor_user;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO admin_user, manager_user, employee_user, auditor_user;
GRANT USAGE ON SCHEMA public TO admin_user, manager_user, employee_user, auditor_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON organizations, departments, employees, projects, project_assignments, performance_reviews TO manager_user;
GRANT USAGE ON SEQUENCE organizations_organization_id_seq, departments_department_id_seq, employees_employee_id_seq, projects_project_id_seq, project_assignments_assignment_id_seq, performance_reviews_review_id_seq TO manager_user;

GRANT SELECT ON organizations, departments, employees, projects, project_assignments TO employee_user;
GRANT SELECT, INSERT ON performance_reviews TO employee_user;
GRANT USAGE ON SEQUENCE performance_reviews_review_id_seq TO employee_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
GRANT SELECT ON audit_logs, role_permissions, permissions TO auditor_user;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_organization_id ON employees(organization_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_organization_id ON projects(organization_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_performance_reviews_employee_id ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_review_date ON performance_reviews(review_date);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp_action);
CREATE INDEX idx_departments_organization_id ON departments(organization_id)