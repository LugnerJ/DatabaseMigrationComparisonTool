DROP DATABASE IF EXISTS enterprise_system;
CREATE DATABASE enterprise_system;

DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS developer_user;
DROP ROLE IF EXISTS viewer_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE viewer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    manager_email VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    job_title VARCHAR(150),
    salary NUMERIC(12, 2),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT true,
    last_review_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    project_budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project_assignments CASCADE;
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_on_project VARCHAR(100),
    allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

DROP TABLE IF EXISTS performance_reviews CASCADE;
CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    reviewer_id INTEGER REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating NUMERIC(3, 2) CHECK (rating >= 1.0 AND rating <= 5.0),
    comments TEXT,
    improvement_areas TEXT,
    strengths TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS salary_history CASCADE;
CREATE TABLE salary_history (
    salary_history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    previous_salary NUMERIC(12, 2),
    new_salary NUMERIC(12, 2) NOT NULL,
    effective_date DATE NOT NULL,
    change_reason VARCHAR(200),
    approved_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS audit_logs CASCADE;
CREATE TABLE audit_logs (
    audit_log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45)
);

DROP TABLE IF EXISTS training_programs CASCADE;
CREATE TABLE training_programs (
    program_id SERIAL PRIMARY KEY,
    program_name VARCHAR(255) NOT NULL,
    program_description TEXT,
    training_category VARCHAR(100),
    start_date DATE NOT NULL,
    end_date DATE,
    duration_hours NUMERIC(8, 2),
    instructor_name VARCHAR(200),
    max_participants INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS training_enrollments CASCADE;
CREATE TABLE training_enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    program_id INTEGER NOT NULL REFERENCES training_programs(program_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    enrollment_date DATE NOT NULL,
    completion_date DATE,
    completion_status VARCHAR(50) DEFAULT 'IN_PROGRESS' CHECK (completion_status IN ('IN_PROGRESS', 'COMPLETED', 'CANCELLED', 'NO_SHOW')),
    score NUMERIC(5, 2) CHECK (score IS NULL OR (score >= 0 AND score <= 100)),
    certificate_issued BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(program_id, employee_id)
);

DROP TABLE IF EXISTS leave_requests CASCADE;
CREATE TABLE leave_requests (
    leave_request_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    leave_type VARCHAR(50) NOT NULL CHECK (leave_type IN ('ANNUAL', 'SICK', 'PERSONAL', 'MATERNITY', 'SABBATICAL', 'UNPAID')),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    number_of_days NUMERIC(6, 2),
    reason TEXT,
    approval_status VARCHAR(50) DEFAULT 'PENDING' CHECK (approval_status IN ('PENDING', 'APPROVED', 'REJECTED', 'CANCELLED')),
    approved_by INTEGER REFERENCES employees(employee_id),
    approval_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employee_skills CASCADE;
CREATE TABLE employee_skills (
    skill_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    skill_name VARCHAR(150) NOT NULL,
    proficiency_level VARCHAR(50) CHECK (proficiency_level IN ('BEGINNER', 'INTERMEDIATE', 'ADVANCED', 'EXPERT')),
    years_of_experience NUMERIC(5, 2),
    last_used_date DATE,
    certification_status BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, skill_name)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email_address ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_performance_reviews_employee_id ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer_id ON performance_reviews(reviewer_id);
CREATE INDEX idx_performance_reviews_review_date ON performance_reviews(review_date);
CREATE INDEX idx_salary_history_employee_id ON salary_history(employee_id);
CREATE INDEX idx_salary_history_effective_date ON salary_history(effective_date);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_change_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_training_enrollments_employee_id ON training_enrollments(employee_id);
CREATE INDEX idx_training_enrollments_program_id ON training_enrollments(program_id);
CREATE INDEX idx_leave_requests_employee_id ON leave_requests(employee_id);
CREATE INDEX idx_leave_requests_start_date ON leave_requests(start_date);
CREATE INDEX idx_employee_skills_employee_id ON employee_skills(employee_id);

GRANT USAGE ON SCHEMA public TO admin_user, analyst_user, developer_user, viewer_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_assignments, performance_reviews, salary_history, training_programs, training_enrollments, leave_requests, employee_skills TO analyst_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_user;

GRANT SELECT ON departments, employees, projects, project_assignments, performance_reviews, training_programs, training_enrollments, leave_requests, employee_skills TO developer_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO developer_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_user;

GRANT SELECT ON departments, employees, projects, project_assignments, performance_reviews, training_programs, training_enrollments, leave_requests, employee_skills TO viewer_user;

ALTER TABLE departments OWNER TO admin_user;
ALTER TABLE employees OWNER TO admin_user;
ALTER TABLE projects OWNER TO admin_user;
ALTER TABLE project_assignments OWNER TO admin_user;
ALTER TABLE performance_reviews OWNER TO admin_user;
ALTER TABLE salary_history OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;
ALTER TABLE training_programs OWNER TO admin_user;
ALTER TABLE training_enrollments OWNER TO admin_user;
ALTER TABLE leave_requests OWNER TO admin_user;
ALTER TABLE employee_skills OWNER TO admin_user;

INSERT INTO departments (department_name, department_code, manager_email, budget_allocation, is_active) VALUES
('Engineering', 'ENG001', 'engineering.manager@company.com', 500000.00, true),
('Human Resources', 'HR001', 'hr.manager@company.com', 200000.00, true),
('Finance', 'FIN001', 'finance.manager@company.com', 300000.00, true),
('Marketing', 'MKT001', 'marketing.manager@company.com', 250000.00, true),
('Operations', 'OPS001', 'operations.manager@company.com', 350000.00, true);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, job_title, salary, hire_date, is_active, created_at) VALUES
('John', 'Smith', 'john.smith@company.com', '+1-555-0101', 1, 'Senior Software Engineer', 95000.00, '2020-03-15', true, CURRENT_TIMESTAMP),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '+1-555-0102', 1, 'Lead Developer', 105000.00, '2019-06-01', true, CURRENT_TIMESTAMP),
('Michael', 'Davis', 'michael.davis@company.com', '+1-555-0103', 2, 'HR Manager', 75000.00, '2021-01-20', true, CURRENT_TIMESTAMP),
('Emily', 'Wilson', 'emily.wilson@company.com', '+1-555-0104', 3, 'Finance Director', 120000.00, '2018-09-10', true, CURRENT_TIMESTAMP),
('Robert', 'Brown', 'robert.brown@company.com', '+1-555-0105', 4, 'Marketing Manager', 80000.00, '2020-11-05', true, CURRENT_TIMESTAMP);

INSERT INTO projects (project_name, project_description, department_id, project_budget, start_date, end_date, project_status) VALUES
('Cloud Migration Initiative', 'Migrate legacy systems to cloud infrastructure', 1, 150000.00, '2024-01-15', '2024-12-31', 'ACTIVE'),
('Data Analytics Platform', 'Build advanced analytics platform for business intelligence', 1, 200000.00, '2024-02-01', '2024-11-30', 'ACTIVE'),
('HR Management System Upgrade', 'Implement new HR management software', 2, 80000.00, '2024-03-01', '2024-08-31', 'PLANNING'),
('Financial Reporting Automation', 'Automate monthly and quarterly financial reporting', 3, 95000.00, '2024-01-01', '2024-09-30', 'ACTIVE'),
('Brand Awareness Campaign', 'Execute comprehensive brand awareness marketing campaign', 4, 120000.00, '2024-02-15', '2024-10-31', 'ACTIVE');