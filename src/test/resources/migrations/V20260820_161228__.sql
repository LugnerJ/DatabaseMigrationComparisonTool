DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS permission_templates;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;

CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL,
    organization_type VARCHAR(50) NOT NULL,
    founded_year INTEGER,
    headquarters_city VARCHAR(100),
    headquarters_country VARCHAR(100),
    total_employees INTEGER DEFAULT 0,
    annual_revenue NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(12, 2),
    employee_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    employment_type VARCHAR(50),
    job_title VARCHAR(255),
    salary NUMERIC(10, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(50) DEFAULT 'Planning',
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocated NUMERIC(12, 2),
    budget_spent NUMERIC(12, 2) DEFAULT 0,
    priority_level VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    team_member_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_team VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE NOT NULL,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignment_date DATE NOT NULL,
    expected_completion_date DATE,
    actual_completion_date DATE,
    task_description TEXT,
    status VARCHAR(50) DEFAULT 'Assigned',
    priority VARCHAR(20),
    hours_allocated INTEGER,
    hours_spent INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_period VARCHAR(50),
    rating_score NUMERIC(3, 1),
    technical_skills_score NUMERIC(3, 1),
    communication_score NUMERIC(3, 1),
    collaboration_score NUMERIC(3, 1),
    leadership_score NUMERIC(3, 1),
    review_comments TEXT,
    reviewer_name VARCHAR(255),
    review_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    fiscal_year INTEGER NOT NULL,
    budget_category VARCHAR(100),
    allocated_amount NUMERIC(12, 2),
    spent_amount NUMERIC(12, 2) DEFAULT 0,
    remaining_amount NUMERIC(12, 2),
    approval_status VARCHAR(50),
    approved_by VARCHAR(255),
    approval_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permission_templates (
    template_id SERIAL PRIMARY KEY,
    template_name VARCHAR(100) NOT NULL UNIQUE,
    template_description TEXT,
    permission_level VARCHAR(50),
    can_read BOOLEAN DEFAULT FALSE,
    can_write BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    can_execute BOOLEAN DEFAULT FALSE,
    can_approve BOOLEAN DEFAULT FALSE,
    can_manage_users BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    user_name VARCHAR(63) NOT NULL,
    template_id INTEGER NOT NULL REFERENCES permission_templates(template_id),
    organization_id INTEGER REFERENCES organizations(organization_id),
    department_id INTEGER REFERENCES departments(department_id),
    granted_date DATE NOT NULL,
    expiry_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(63),
    table_affected VARCHAR(255),
    operation_type VARCHAR(50),
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

INSERT INTO organizations (organization_name, organization_type, founded_year, headquarters_city, headquarters_country, total_employees, annual_revenue, is_active) VALUES
('TechCorp International', 'Technology', 2010, 'San Francisco', 'United States', 1500, 250000000.00, TRUE),
('GlobalFinance Ltd', 'Financial Services', 2005, 'London', 'United Kingdom', 2000, 500000000.00, TRUE),
('InnovateLabs Inc', 'Research & Development', 2015, 'Boston', 'United States', 800, 150000000.00, TRUE);

INSERT INTO departments (organization_id, department_name, department_code, manager_name, budget_allocation, employee_count, is_active) VALUES
(1, 'Engineering', 'ENG', 'John Smith', 500000.00, 250, TRUE),
(1, 'Sales', 'SAL', 'Jane Doe', 300000.00, 150, TRUE),
(2, 'Trading', 'TRD', 'Michael Johnson', 750000.00, 300, TRUE),
(3, 'Development', 'DEV', 'Sarah Williams', 400000.00, 200, TRUE);

INSERT INTO employees (organization_id, department_id, first_name, last_name, email_address, phone_number, hire_date, employment_type, job_title, salary, is_active) VALUES
(1, 1, 'Robert', 'Brown', 'robert.brown@techcorp.com', '+1-555-0101', '2018-03-15', 'Full-Time', 'Senior Software Engineer', 120000.00, TRUE),
(1, 1, 'Emily', 'Davis', 'emily.davis@techcorp.com', '+1-555-0102', '2019-06-20', 'Full-Time', 'Software Developer', 95000.00, TRUE),
(1, 2, 'David', 'Miller', 'david.miller@techcorp.com', '+1-555-0103', '2017-01-10', 'Full-Time', 'Sales Manager', 105000.00, TRUE),
(2, 3, 'Jennifer', 'Wilson', 'jennifer.wilson@globalfinance.com', '+44-20-555-0104', '2016-05-12', 'Full-Time', 'Senior Trader', 150000.00, TRUE),
(3, 4, 'Christopher', 'Moore', 'christopher.moore@innovatelabs.com', '+1-617-555-0105', '2020-08-03', 'Full-Time', 'Lead Developer', 130000.00, TRUE);

INSERT INTO projects (organization_id, project_name, project_description, project_status, start_date, end_date, budget_allocated, priority_level, is_active) VALUES
(1, 'Cloud Migration Initiative', 'Migrate all legacy systems to cloud infrastructure', 'In Progress', '2023-01-15', '2024-06-30', 500000.00, 'High', TRUE),
(1, 'Mobile App Development', 'Develop cross-platform mobile application', 'Planning', '2024-02-01', '2024-12-31', 300000.00, 'Medium', TRUE),
(2, 'Risk Management System', 'Implement advanced risk analytics platform', 'In Progress', '2023-06-20', '2024-09-30', 750000.00, 'Critical', TRUE),
(3, 'AI Research Initiative', 'Research and develop AI-based solutions', 'Planning', '2024-03-01', '2025-03-01', 400000.00, 'High', TRUE);

INSERT INTO permission_templates (template_name, template_description, permission_level, can_read, can_write, can_delete, can_execute, can_approve, can_manage_users) VALUES
('Administrator', 'Full system access with all permissions', 'Admin', TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
('Manager', 'Department management and reporting access', 'Manager', TRUE, TRUE, FALSE, FALSE, TRUE, FALSE),
('Contributor', 'Standard read and write access', 'User', TRUE, TRUE, FALSE, FALSE, FALSE, FALSE),
('Viewer', 'Read-only access to information', 'ReadOnly', TRUE, FALSE, FALSE, FALSE, FALSE, FALSE);

INSERT INTO user_permissions (user_name, template_id, organization_id, department_id, granted_date, is_active) VALUES
('app_admin', 1, 1, NULL, CURRENT_DATE, TRUE),
('app_user', 3, 1, 1, CURRENT_DATE, TRUE),
('app_readonly', 4, 1, NULL, CURRENT_DATE, TRUE);