DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salary_histories;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;

CREATE TABLE organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_description TEXT,
  organization_established_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  organization_status VARCHAR(50) DEFAULT 'active',
  organization_contact_email VARCHAR(255),
  organization_phone_number VARCHAR(20),
  organization_website_url VARCHAR(500),
  organization_headquarters_country VARCHAR(100),
  organization_employee_count INTEGER DEFAULT 0,
  organization_annual_revenue NUMERIC(15, 2),
  organization_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  organization_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  department_organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) UNIQUE,
  department_description TEXT,
  department_budget NUMERIC(12, 2) DEFAULT 0.00,
  department_head_name VARCHAR(255),
  department_established_date DATE,
  department_status VARCHAR(50) DEFAULT 'operational',
  department_location VARCHAR(255),
  department_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  department_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id BIGSERIAL PRIMARY KEY,
  employee_first_name VARCHAR(100) NOT NULL,
  employee_last_name VARCHAR(100) NOT NULL,
  employee_email_address VARCHAR(255) UNIQUE NOT NULL,
  employee_phone_number VARCHAR(20),
  employee_date_of_birth DATE,
  employee_hire_date DATE NOT NULL,
  employee_department_id BIGINT NOT NULL REFERENCES departments(department_id),
  employee_organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  employee_job_title VARCHAR(255),
  employee_salary NUMERIC(10, 2),
  employee_employment_type VARCHAR(50) DEFAULT 'full-time',
  employee_employment_status VARCHAR(50) DEFAULT 'active',
  employee_manager_id BIGINT REFERENCES employees(employee_id),
  employee_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  employee_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id BIGSERIAL PRIMARY KEY,
  project_name VARCHAR(300) NOT NULL,
  project_description TEXT,
  project_organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  project_department_id BIGINT REFERENCES departments(department_id),
  project_start_date DATE NOT NULL,
  project_end_date DATE,
  project_budget NUMERIC(12, 2),
  project_actual_cost NUMERIC(12, 2) DEFAULT 0.00,
  project_status VARCHAR(50) DEFAULT 'planning',
  project_priority VARCHAR(50) DEFAULT 'medium',
  project_manager_id BIGINT NOT NULL REFERENCES employees(employee_id),
  project_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  project_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  assignment_project_id BIGINT NOT NULL REFERENCES projects(project_id),
  assignment_employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  assignment_role_name VARCHAR(255) NOT NULL,
  assignment_allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_status VARCHAR(50) DEFAULT 'active',
  assignment_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  assignment_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(assignment_project_id, assignment_employee_id)
);

CREATE TABLE performance_reviews (
  review_id BIGSERIAL PRIMARY KEY,
  review_employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  review_reviewer_id BIGINT NOT NULL REFERENCES employees(employee_id),
  review_period_start_date DATE NOT NULL,
  review_period_end_date DATE NOT NULL,
  review_overall_rating NUMERIC(3, 1),
  review_performance_score NUMERIC(5, 2),
  review_technical_skills_rating NUMERIC(3, 1),
  review_communication_rating NUMERIC(3, 1),
  review_teamwork_rating NUMERIC(3, 1),
  review_leadership_rating NUMERIC(3, 1),
  review_comments TEXT,
  review_recommendations TEXT,
  review_status VARCHAR(50) DEFAULT 'draft',
  review_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  review_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_histories (
  salary_history_id BIGSERIAL PRIMARY KEY,
  salary_history_employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  salary_history_previous_amount NUMERIC(10, 2),
  salary_history_new_amount NUMERIC(10, 2) NOT NULL,
  salary_history_effective_date DATE NOT NULL,
  salary_history_change_reason VARCHAR(255),
  salary_history_approved_by_id BIGINT REFERENCES employees(employee_id),
  salary_history_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  audit_log_table_name VARCHAR(255) NOT NULL,
  audit_log_record_id BIGINT NOT NULL,
  audit_log_action_type VARCHAR(50) NOT NULL,
  audit_log_changed_by_user VARCHAR(255) NOT NULL,
  audit_log_change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  audit_log_old_values TEXT,
  audit_log_new_values TEXT,
  audit_log_ip_address VARCHAR(45),
  audit_log_description TEXT
);

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

CREATE INDEX idx_organizations_status ON organizations(organization_status);
CREATE INDEX idx_departments_org_id ON departments(department_organization_id);
CREATE INDEX idx_departments_status ON departments(department_status);
CREATE INDEX idx_employees_org_id ON employees(employee_organization_id);
CREATE INDEX idx_employees_dept_id ON employees(employee_department_id);
CREATE INDEX idx_employees_email ON employees(employee_email_address);
CREATE INDEX idx_employees_status ON employees(employee_employment_status);
CREATE INDEX idx_projects_org_id ON projects(project_organization_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_assignments_project ON project_assignments(assignment_project_id);
CREATE INDEX idx_assignments_employee ON project_assignments(assignment_employee_id);
CREATE INDEX idx_reviews_employee ON performance_reviews(review_employee_id);
CREATE INDEX idx_reviews_reviewer ON performance_reviews(review_reviewer_id);
CREATE INDEX idx_salary_employee ON salary_histories(salary_history_employee_id);
CREATE INDEX idx_audit_table ON audit_logs(audit_log_table_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(audit_log_change_timestamp);