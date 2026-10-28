DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE migration_db TO migration_admin;
GRANT CONNECT ON DATABASE migration_db TO migration_readonly;
GRANT CONNECT ON DATABASE migration_db TO migration_developer;
CREATE SCHEMA IF NOT EXISTS app_schema;
GRANT USAGE ON SCHEMA app_schema TO migration_admin;
GRANT USAGE ON SCHEMA app_schema TO migration_readonly;
GRANT USAGE ON SCHEMA app_schema TO migration_developer;
DROP TABLE IF EXISTS app_schema.organizations;
CREATE TABLE app_schema.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_email VARCHAR(255) NOT NULL,
  organization_phone VARCHAR(20),
  organization_website VARCHAR(255),
  organization_country VARCHAR(100),
  organization_city VARCHAR(100),
  organization_postal_code VARCHAR(20),
  organization_address_line_one VARCHAR(255),
  organization_address_line_two VARCHAR(255),
  organization_established_date DATE,
  organization_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.departments;
CREATE TABLE app_schema.departments (
  department_id BIGSERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL,
  department_description TEXT,
  organization_id BIGINT NOT NULL REFERENCES app_schema.organizations(organization_id),
  department_head_name VARCHAR(255),
  department_budget NUMERIC(15, 2),
  department_established_date DATE,
  department_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.employees;
CREATE TABLE app_schema.employees (
  employee_id BIGSERIAL PRIMARY KEY,
  employee_first_name VARCHAR(100) NOT NULL,
  employee_last_name VARCHAR(100) NOT NULL,
  employee_email VARCHAR(255) UNIQUE NOT NULL,
  employee_phone VARCHAR(20),
  employee_date_of_birth DATE,
  employee_hire_date DATE NOT NULL,
  employee_salary NUMERIC(12, 2),
  employee_position_title VARCHAR(255),
  department_id BIGINT NOT NULL REFERENCES app_schema.departments(department_id),
  organization_id BIGINT NOT NULL REFERENCES app_schema.organizations(organization_id),
  employee_status VARCHAR(50) DEFAULT 'ACTIVE',
  employee_is_manager BOOLEAN DEFAULT FALSE,
  employee_manager_id BIGINT REFERENCES app_schema.employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.projects;
CREATE TABLE app_schema.projects (
  project_id BIGSERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  project_start_date DATE NOT NULL,
  project_end_date DATE,
  project_budget NUMERIC(15, 2),
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  department_id BIGINT NOT NULL REFERENCES app_schema.departments(department_id),
  organization_id BIGINT NOT NULL REFERENCES app_schema.organizations(organization_id),
  project_lead_employee_id BIGINT REFERENCES app_schema.employees(employee_id),
  project_priority VARCHAR(50) DEFAULT 'MEDIUM',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.project_assignments;
CREATE TABLE app_schema.project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES app_schema.projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES app_schema.employees(employee_id),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_role_title VARCHAR(255),
  assignment_allocation_percentage NUMERIC(5, 2),
  assignment_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.tasks;
CREATE TABLE app_schema.tasks (
  task_id BIGSERIAL PRIMARY KEY,
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  project_id BIGINT NOT NULL REFERENCES app_schema.projects(project_id),
  assigned_to_employee_id BIGINT REFERENCES app_schema.employees(employee_id),
  task_start_date DATE,
  task_due_date DATE NOT NULL,
  task_completion_date DATE,
  task_status VARCHAR(50) DEFAULT 'TODO',
  task_priority VARCHAR(50) DEFAULT 'MEDIUM',
  task_estimated_hours NUMERIC(10, 2),
  task_actual_hours NUMERIC(10, 2),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.performance_reviews;
CREATE TABLE app_schema.performance_reviews (
  review_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES app_schema.employees(employee_id),
  review_period_start_date DATE NOT NULL,
  review_period_end_date DATE NOT NULL,
  reviewed_by_employee_id BIGINT NOT NULL REFERENCES app_schema.employees(employee_id),
  review_rating_score NUMERIC(3, 1),
  review_communication_score NUMERIC(3, 1),
  review_teamwork_score NUMERIC(3, 1),
  review_innovation_score NUMERIC(3, 1),
  review_comments TEXT,
  review_recommendations TEXT,
  review_status VARCHAR(50) DEFAULT 'DRAFT',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.leave_requests;
CREATE TABLE app_schema.leave_requests (
  leave_request_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES app_schema.employees(employee_id),
  leave_start_date DATE NOT NULL,
  leave_end_date DATE NOT NULL,
  leave_type VARCHAR(100) NOT NULL,
  leave_reason TEXT,
  leave_status VARCHAR(50) DEFAULT 'PENDING',
  approved_by_employee_id BIGINT REFERENCES app_schema.employees(employee_id),
  approval_date DATE,
  approval_comments TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS app_schema.audit_logs;
CREATE TABLE app_schema.audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  audit_table_name VARCHAR(255) NOT NULL,
  audit_operation_type VARCHAR(50) NOT NULL,
  audit_record_id BIGINT,
  audit_performed_by_user VARCHAR(255),
  audit_change_details TEXT,
  audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON app_schema.organizations TO migration_readonly;
GRANT SELECT ON app_schema.departments TO migration_readonly;
GRANT SELECT ON app_schema.employees TO migration_readonly;
GRANT SELECT ON app_schema.projects TO migration_readonly;
GRANT SELECT ON app_schema.project_assignments TO migration_readonly;
GRANT SELECT ON app_schema.tasks TO migration_readonly;
GRANT SELECT ON app_schema.performance_reviews TO migration_readonly;
GRANT SELECT ON app_schema.leave_requests TO migration_readonly;
GRANT SELECT ON app_schema.audit_logs TO migration_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.organizations TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.departments TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.employees TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.projects TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.project_assignments TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.tasks TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.performance_reviews TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.leave_requests TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.audit_logs TO migration_developer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_schema TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_schema TO migration_admin;
GRANT USAGE ON SCHEMA app_schema TO PUBLIC;
CREATE INDEX idx_organizations_status ON app_schema.organizations(organization_status);
CREATE INDEX idx_organizations_country ON app_schema.organizations(organization_country);
CREATE INDEX idx_departments_organization_id ON app_schema.departments(organization_id);
CREATE INDEX idx_departments_status ON app_schema.departments(department_status);
CREATE INDEX idx_employees_department_id ON app_schema.employees(department_id);
CREATE INDEX idx_employees_organization_id ON app_schema.employees(organization_id);
CREATE INDEX idx_employees_email ON app_schema.employees(employee_email);
CREATE INDEX idx_employees_status ON app_schema.employees(employee_status);
CREATE INDEX idx_employees_manager_id ON app_schema.employees(employee_manager_id);
CREATE INDEX idx_projects_department_id ON app_schema.projects(department_id);
CREATE INDEX idx_projects_organization_id ON app_schema.projects(organization_id);
CREATE INDEX idx_projects_status ON app_schema.projects(project_status);
CREATE INDEX idx_projects_lead_employee_id ON app_schema.projects(project_lead_employee_id);
CREATE INDEX idx_project_assignments_project_id ON app_schema.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON app_schema.project_assignments(employee_id);
CREATE INDEX idx_project_assignments_status ON app_schema.project_assignments(assignment_status);
CREATE INDEX idx_tasks_project_id ON app_schema.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to_employee_id ON app_schema.tasks(assigned_to_employee_id);
CREATE INDEX idx_tasks_status ON app_schema.tasks(task_status);
CREATE INDEX idx_tasks_priority ON app_schema.tasks(task_priority);
CREATE INDEX idx_performance_reviews_employee_id ON app_schema.performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewed_by_employee_id ON app_schema.performance_reviews(reviewed_by_employee_id);
CREATE INDEX idx_performance_reviews_status ON app_schema.performance_reviews(review_status);
CREATE INDEX idx_leave_requests_employee_id ON app_schema.leave_requests(employee_id);
CREATE INDEX idx_leave_requests_approved_by_employee_id ON app_schema.leave_requests(approved_by_employee_id);
CREATE INDEX idx_leave_requests_status ON app_schema.leave_requests(leave_status);
CREATE INDEX idx_audit_logs_table_name ON app_schema.audit_logs(audit_table_name);
CREATE INDEX idx_audit_logs_timestamp ON app_schema.audit_logs(audit_timestamp)