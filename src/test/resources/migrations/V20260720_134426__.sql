DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS budget_tracking CASCADE;
DROP TABLE IF EXISTS resource_allocations CASCADE;
DROP TABLE IF EXISTS performance_metrics CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;

CREATE TABLE organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  contact_email VARCHAR(255) NOT NULL,
  phone_number VARCHAR(20),
  website_url VARCHAR(500),
  registration_number VARCHAR(100),
  tax_id VARCHAR(50),
  country VARCHAR(100),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  street_address VARCHAR(255)
);

CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_code VARCHAR(50) NOT NULL,
  manager_name VARCHAR(255),
  budget_allocation NUMERIC(15, 2),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(organization_id, department_code)
);

CREATE TABLE employees (
  employee_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(150),
  employment_status VARCHAR(50),
  hire_date DATE,
  salary NUMERIC(12, 2),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
  project_id BIGSERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  project_status VARCHAR(50),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  project_manager_id BIGINT REFERENCES employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2),
  assignment_start_date DATE,
  assignment_end_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_allocation CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100),
  CONSTRAINT valid_assignment_dates CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date),
  UNIQUE(project_id, employee_id)
);

CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id BIGINT NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  user_agent TEXT
);

CREATE TABLE performance_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  performance_score NUMERIC(5, 2),
  attendance_rate NUMERIC(5, 2),
  project_completion_rate NUMERIC(5, 2),
  quality_score NUMERIC(5, 2),
  feedback TEXT,
  reviewed_by VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_review_dates CHECK (review_period_end >= review_period_start),
  CONSTRAINT valid_performance_score CHECK (performance_score >= 0 AND performance_score <= 100),
  CONSTRAINT valid_attendance_rate CHECK (attendance_rate >= 0 AND attendance_rate <= 100),
  CONSTRAINT valid_project_completion CHECK (project_completion_rate >= 0 AND project_completion_rate <= 100),
  CONSTRAINT valid_quality_score CHECK (quality_score >= 0 AND quality_score <= 100)
);

CREATE TABLE resource_allocations (
  resource_allocation_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES projects(project_id),
  resource_type VARCHAR(100) NOT NULL,
  quantity NUMERIC(10, 2) NOT NULL,
  unit_cost NUMERIC(12, 2),
  allocation_date DATE NOT NULL,
  deallocation_date DATE,
  allocation_status VARCHAR(50),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_quantity CHECK (quantity > 0),
  CONSTRAINT valid_unit_cost CHECK (unit_cost > 0),
  CONSTRAINT valid_resource_dates CHECK (deallocation_date IS NULL OR deallocation_date >= allocation_date)
);

CREATE TABLE budget_tracking (
  budget_tracking_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES projects(project_id),
  budget_category VARCHAR(100) NOT NULL,
  planned_amount NUMERIC(15, 2) NOT NULL,
  actual_spent NUMERIC(15, 2),
  forecast_remaining NUMERIC(15, 2),
  tracking_month DATE NOT NULL,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_amounts CHECK (planned_amount >= 0 AND actual_spent >= 0)
);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON organizations, departments, employees, projects, project_assignments, performance_metrics, resource_allocations, budget_tracking TO app_user;
GRANT SELECT ON organizations, departments, employees, projects, project_assignments, performance_metrics, resource_allocations, budget_tracking, audit_logs TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_user, app_readonly;

CREATE INDEX idx_employees_organization_id ON employees(organization_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_projects_organization_id ON projects(organization_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_manager_id ON projects(project_manager_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_performance_metrics_employee_id ON performance_metrics(employee_id);
CREATE INDEX idx_resource_allocations_project_id ON resource_allocations(project_id);
CREATE INDEX idx_budget_tracking_project_id ON budget_tracking(project_id)