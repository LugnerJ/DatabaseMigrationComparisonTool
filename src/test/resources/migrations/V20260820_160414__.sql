DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS readonly_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS public;
GRANT USAGE ON SCHEMA public TO app_user, admin_user, readonly_user;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    department_description TEXT,
    budget_allocation NUMERIC(12, 2),
    fiscal_year INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    employee_code VARCHAR(50) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    termination_date DATE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    position_title VARCHAR(150) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    employment_status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER REFERENCES employees(employee_id),
    employment_type VARCHAR(50),
    home_address TEXT,
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    project_start_date DATE NOT NULL,
    project_end_date DATE NOT NULL,
    project_status VARCHAR(50),
    budget_allocated NUMERIC(12, 2),
    actual_cost NUMERIC(12, 2),
    project_manager_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level VARCHAR(50),
    deliverables TEXT,
    expected_roi NUMERIC(5, 2)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    role_in_project VARCHAR(150),
    allocation_percentage NUMERIC(5, 2),
    hours_allocated INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assignment_status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
    performance_score NUMERIC(5, 2),
    technical_skills_rating NUMERIC(5, 2),
    communication_rating NUMERIC(5, 2),
    leadership_rating NUMERIC(5, 2),
    overall_feedback TEXT,
    improvement_areas TEXT,
    strengths TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    review_period_start DATE,
    review_period_end DATE,
    recommendation VARCHAR(100)
);
CREATE TABLE salary_history (
    salary_history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    old_salary NUMERIC(10, 2),
    new_salary NUMERIC(10, 2) NOT NULL,
    salary_change_date DATE NOT NULL,
    change_reason VARCHAR(255),
    approval_manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    change_type VARCHAR(50),
    percentage_increase NUMERIC(5, 2)
);
CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id INTEGER,
    changed_values JSON,
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(50),
    session_id VARCHAR(255),
    old_values JSON,
    new_values JSON,
    operation_status VARCHAR(50)
);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_performance_employee ON employee_performance(employee_id);
CREATE INDEX idx_performance_review_date ON employee_performance(review_date);
CREATE INDEX idx_salary_history_employee ON salary_history(employee_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO app_user;
GRANT SELECT, INSERT, UPDATE ON salary_history TO app_user;
GRANT SELECT ON audit_logs TO app_user;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;
GRANT SELECT ON employee_performance TO readonly_user;
GRANT SELECT ON salary_history TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;