DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_developer;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH NOLOGIN;
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_developer;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;

CREATE TABLE IF NOT EXISTS organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  organization_description TEXT,
  organization_status VARCHAR(20) DEFAULT 'active',
  organization_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  organization_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  organization_founded_year INTEGER,
  organization_website VARCHAR(255),
  organization_email VARCHAR(255),
  organization_phone VARCHAR(20),
  organization_address VARCHAR(500),
  organization_city VARCHAR(100),
  organization_state VARCHAR(100),
  organization_country VARCHAR(100),
  organization_postal_code VARCHAR(20),
  organization_timezone VARCHAR(50),
  organization_currency_code VARCHAR(3),
  organization_metadata JSON
);

CREATE TABLE IF NOT EXISTS departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  department_description TEXT,
  department_head_name VARCHAR(255),
  department_budget NUMERIC(15,2),
  department_status VARCHAR(20) DEFAULT 'active',
  department_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  department_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  department_floor_number INTEGER,
  department_building_name VARCHAR(255),
  department_phone_extension VARCHAR(10),
  department_email VARCHAR(255),
  UNIQUE(organization_id, department_code)
);

CREATE TABLE IF NOT EXISTS employees (
  employee_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  employee_first_name VARCHAR(100) NOT NULL,
  employee_last_name VARCHAR(100) NOT NULL,
  employee_email VARCHAR(255) NOT NULL UNIQUE,
  employee_phone VARCHAR(20),
  employee_hire_date DATE NOT NULL,
  employee_status VARCHAR(20) DEFAULT 'active',
  employee_job_title VARCHAR(255),
  employee_salary NUMERIC(12,2),
  employee_birth_date DATE,
  employee_gender VARCHAR(20),
  employee_address VARCHAR(500),
  employee_city VARCHAR(100),
  employee_state VARCHAR(100),
  employee_country VARCHAR(100),
  employee_postal_code VARCHAR(20),
  employee_emergency_contact_name VARCHAR(255),
  employee_emergency_contact_phone VARCHAR(20),
  employee_manager_id BIGINT REFERENCES employees(employee_id),
  employee_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  employee_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  employee_metadata JSON
);

CREATE TABLE IF NOT EXISTS projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL,
  project_description TEXT,
  project_status VARCHAR(20) DEFAULT 'planning',
  project_start_date DATE,
  project_end_date DATE,
  project_budget NUMERIC(15,2),
  project_actual_cost NUMERIC(15,2),
  project_progress_percentage NUMERIC(5,2),
  project_priority VARCHAR(20),
  project_client_name VARCHAR(255),
  project_manager_employee_id BIGINT REFERENCES employees(employee_id),
  project_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  project_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, project_code)
);

CREATE TABLE IF NOT EXISTS project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  assignment_role VARCHAR(100),
  assignment_percentage NUMERIC(5,2),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_status VARCHAR(20) DEFAULT 'active',
  assignment_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assignment_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE IF NOT EXISTS performance_reviews (
  review_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  reviewer_employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  review_date DATE NOT NULL,
  review_rating NUMERIC(3,1),
  review_comments TEXT,
  review_strengths TEXT,
  review_improvements TEXT,
  review_goals TEXT,
  review_overall_score NUMERIC(5,2),
  review_status VARCHAR(20) DEFAULT 'draft',
  review_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  review_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS training_programs (
  program_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  program_name VARCHAR(255) NOT NULL,
  program_description TEXT,
  program_category VARCHAR(100),
  program_duration_hours NUMERIC(7,2),
  program_provider_name VARCHAR(255),
  program_cost NUMERIC(10,2),
  program_status VARCHAR(20) DEFAULT 'active',
  program_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  program_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS employee_training_records (
  training_record_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  program_id BIGINT NOT NULL REFERENCES training_programs(program_id),
  completion_date DATE,
  score NUMERIC(5,2),
  status VARCHAR(20) DEFAULT 'enrolled',
  certificate_number VARCHAR(100),
  training_record_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  training_record_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, program_id)
);

CREATE TABLE IF NOT EXISTS leave_requests (
  leave_request_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  leave_type VARCHAR(50) NOT NULL,
  leave_start_date DATE NOT NULL,
  leave_end_date DATE NOT NULL,
  leave_number_of_days NUMERIC(7,2),
  leave_reason TEXT,
  leave_status VARCHAR(20) DEFAULT 'pending',
  approver_employee_id BIGINT REFERENCES employees(employee_id),
  approval_date DATE,
  approval_comments TEXT,
  leave_request_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  leave_request_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS salary_records (
  salary_record_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  salary_year INTEGER NOT NULL,
  salary_month INTEGER NOT NULL,
  salary_gross_amount NUMERIC(12,2),
  salary_deductions NUMERIC(12,2),
  salary_net_amount NUMERIC(12,2),
  salary_bonus NUMERIC(10,2),
  salary_overtime_hours NUMERIC(7,2),
  salary_processed_date DATE,
  salary_record_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, salary_year, salary_month)
);

CREATE INDEX idx_organizations_status ON organizations(organization_status);
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_departments_status ON departments(department_status);
CREATE INDEX idx_employees_organization ON employees(organization_id);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_status ON employees(employee_status);
CREATE INDEX idx_employees_email ON employees(employee_email);
CREATE INDEX idx_projects_organization ON projects(organization_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_performance_reviews_employee ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_date ON performance_reviews(review_date);
CREATE INDEX idx_training_programs_organization ON training_programs(organization_id);
CREATE INDEX idx_employee_training_employee ON employee_training_records(employee_id);
CREATE INDEX idx_leave_requests_employee ON leave_requests(employee_id);
CREATE INDEX idx_leave_requests_status ON leave_requests(leave_status);
CREATE INDEX idx_salary_records_employee ON salary_records(employee_id);
CREATE INDEX idx_salary_records_period ON salary_records(salary_year, salary_month);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON performance_reviews TO app_readonly;
GRANT SELECT ON training_programs TO app_readonly;
GRANT SELECT ON employee_training_records TO app_readonly;
GRANT SELECT ON leave_requests TO app_readonly;
GRANT SELECT ON salary_records TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON performance_reviews TO app_user;
GRANT SELECT, INSERT, UPDATE ON training_programs TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_training_records TO app_user;
GRANT SELECT, INSERT, UPDATE ON leave_requests TO app_user;
GRANT SELECT, INSERT, UPDATE ON salary_records TO app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON training_programs TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_training_records TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON leave_requests TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON salary_records TO app_developer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER TABLE organizations OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE project_assignments OWNER TO app_admin;
ALTER TABLE performance_reviews OWNER TO app_admin;
ALTER TABLE training_programs OWNER TO app_admin;
ALTER TABLE employee_training_records OWNER TO app_admin;
ALTER TABLE leave_requests OWNER TO app_admin;
ALTER TABLE salary_records OWNER TO app_admin;