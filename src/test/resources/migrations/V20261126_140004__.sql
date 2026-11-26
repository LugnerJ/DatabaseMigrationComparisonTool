DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS service_app;
CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    CONSTRAINT fk_company FOREIGN KEY (company_id) REFERENCES companies(id)
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE NOT NULL,
    bio TEXT,
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    phone_number VARCHAR(50),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(id)
);
CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL,
    dept_name VARCHAR(100),
    dept_code VARCHAR(10),
    manager_id INTEGER,
    CONSTRAINT fk_dept_company FOREIGN KEY (company_id) REFERENCES companies(id),
    CONSTRAINT fk_dept_manager FOREIGN KEY (manager_id) REFERENCES employees(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    CONSTRAINT fk_project_dept FOREIGN KEY (dept_id) REFERENCES company_departments(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pm_project FOREIGN KEY (project_id) REFERENCES projects(id),
    CONSTRAINT fk_pm_employee FOREIGN KEY (employee_id) REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    description TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO companies (name, industry, established_date, tax_identifier) VALUES ('Acme Corp', 'Technology', '2000-01-01', 'TAX-12345');
INSERT INTO companies (name, industry, established_date, tax_identifier) VALUES ('Globex', 'Logistics', '1995-05-15', 'TAX-67890');
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@acme.com', '2020-02-01', 85000.00);
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@acme.com', '2021-03-10', 92000.00);
INSERT INTO employee_profiles (employee_id, bio, address_city) VALUES (1, 'Software Engineer', 'New York');
INSERT INTO employee_profiles (employee_id, bio, address_city) VALUES (2, 'System Architect', 'San Francisco');
INSERT INTO company_departments (company_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO company_departments (company_id, dept_name, dept_code) VALUES (1, 'Operations', 'OPS');
INSERT INTO projects (dept_id, project_name, budget, status) VALUES (1, 'Cloud Migration', 500000.00, 'In Progress');
INSERT INTO projects (dept_id, project_name, budget, status) VALUES (2, 'Fleet Update', 250000.00, 'Planning');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Database Schema Redesign', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Global toggle for system maintenance');
INSERT INTO system_configurations (config_key, config_value, description) VALUES ('MAX_RETRIES', '3', 'Max login retry count');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100);
ALTER TABLE companies ADD COLUMN website VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN graduation_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_by_employee_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN contact_phone VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN last_updated_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_policy_id INTEGER;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50) DEFAULT 'English';
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_members ADD COLUMN weekly_capacity_percentage INTEGER;
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE companies ADD COLUMN timezone VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_configurations ADD COLUMN environment_name VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN head_office_address TEXT;
ALTER TABLE system_configurations ADD COLUMN max_concurrent_users INTEGER DEFAULT 100;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN professional_title VARCHAR(100);
ALTER TABLE project_members ADD COLUMN vacation_notice_days INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE companies ADD COLUMN founding_member_id INTEGER;
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN component_name VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN cache_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN office_location_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE companies ADD COLUMN stock_ticker VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN virtual_office_link TEXT;
ALTER TABLE project_members ADD COLUMN security_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE audit_logs ADD COLUMN module_id VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN retry_delay_seconds INTEGER DEFAULT 30;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE companies ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN log_retention_days INTEGER DEFAULT 365;
ALTER TABLE company_departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN global_hq_address TEXT;
ALTER TABLE project_members ADD COLUMN shift_start_hour INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN budget_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_end_hour INTEGER;
ALTER TABLE companies ADD COLUMN legal_entity_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_configurations ADD COLUMN maintenance_start_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN automated_test_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_project_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN internal_alias VARCHAR(50);
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255) DEFAULT 'default';
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50)