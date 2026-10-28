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

DROP TABLE IF EXISTS employee_office_assignments CASCADE;
DROP TABLE IF EXISTS company_offices CASCADE;
DROP TABLE IF EXISTS department_budget_allocations CASCADE;
DROP TABLE IF EXISTS employee_leave_requests CASCADE;
DROP TABLE IF EXISTS employee_salary_history CASCADE;
DROP TABLE IF EXISTS employee_certifications CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS employee_performance_reviews CASCADE;
DROP TABLE IF EXISTS company_employees CASCADE;
DROP TABLE IF EXISTS company_departments CASCADE;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code CHAR(10) NOT NULL UNIQUE,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    budget NUMERIC(15,2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    termination_date DATE,
    department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
    job_title VARCHAR(150) NOT NULL,
    salary NUMERIC(12,2) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES company_employees(employee_id),
    review_date DATE NOT NULL,
    reviewer_employee_id BIGINT REFERENCES company_employees(employee_id),
    overall_rating NUMERIC(3,2),
    technical_skills_rating NUMERIC(3,2),
    communication_rating NUMERIC(3,2),
    teamwork_rating NUMERIC(3,2),
    review_comments TEXT,
    recommendations TEXT,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    project_assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES company_employees(employee_id),
    project_name VARCHAR(255) NOT NULL,
    project_start_date DATE NOT NULL,
    project_end_date DATE,
    role_in_project VARCHAR(150),
    hours_allocated_per_week NUMERIC(5,2),
    project_status VARCHAR(50) DEFAULT 'ACTIVE',
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_certifications (
    certification_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES company_employees(employee_id),
    certification_name VARCHAR(255) NOT NULL,
    certification_provider VARCHAR(255),
    issue_date DATE NOT NULL,
    expiration_date DATE,
    credential_id VARCHAR(100),
    credential_url VARCHAR(500),
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_salary_history (
    salary_history_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES company_employees(employee_id),
    previous_salary NUMERIC(12,2) NOT NULL,
    new_salary NUMERIC(12,2) NOT NULL,
    salary_change_date DATE NOT NULL,
    change_reason VARCHAR(255),
    approved_by_employee_id BIGINT REFERENCES company_employees(employee_id),
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_leave_requests (
    leave_request_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES company_employees(employee_id),
    leave_type VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    number_of_days NUMERIC(5,1),
    leave_status VARCHAR(50) DEFAULT 'PENDING',
    approved_by_employee_id BIGINT REFERENCES company_employees(employee_id),
    approval_timestamp TIMESTAMP WITH TIME ZONE,
    rejection_reason TEXT,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budget_allocations (
    budget_allocation_id BIGSERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
    fiscal_year INTEGER NOT NULL,
    quarter_number INTEGER,
    allocated_amount NUMERIC(15,2) NOT NULL,
    spent_amount NUMERIC(15,2) DEFAULT 0,
    allocation_status VARCHAR(50) DEFAULT 'ACTIVE',
    notes TEXT,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_offices (
    office_id SERIAL PRIMARY KEY,
    office_name VARCHAR(255) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    capacity INTEGER,
    office_phone VARCHAR(20),
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_office_assignments (
    office_assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES company_employees(employee_id),
    office_id INTEGER NOT NULL REFERENCES company_offices(office_id),
    desk_location VARCHAR(50),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_primary_office BOOLEAN DEFAULT FALSE,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department ON company_employees(department_id);
CREATE INDEX idx_employees_email ON company_employees(email_address);
CREATE INDEX idx_employees_status ON company_employees(employment_status);
CREATE INDEX idx_reviews_employee ON employee_performance_reviews(employee_id);
CREATE INDEX idx_reviews_reviewer ON employee_performance_reviews(reviewer_employee_id);
CREATE INDEX idx_projects_employee ON employee_projects(employee_id);
CREATE INDEX idx_certifications_employee ON employee_certifications(employee_id);
CREATE INDEX idx_salary_history_employee ON employee_salary_history(employee_id);
CREATE INDEX idx_leave_requests_employee ON employee_leave_requests(employee_id);
CREATE INDEX idx_leave_requests_status ON employee_leave_requests(leave_status);
CREATE INDEX idx_budget_allocations_department ON department_budget_allocations(department_id);
CREATE INDEX idx_office_assignments_employee ON employee_office_assignments(employee_id);
CREATE INDEX idx_office_assignments_office ON employee_office_assignments(office_id);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;