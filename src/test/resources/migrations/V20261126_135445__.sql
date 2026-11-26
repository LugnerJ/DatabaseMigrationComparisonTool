DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    cost_center_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    internal_ref_id UUID
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    ssn_hash VARCHAR(255),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    work_location_id INTEGER,
    timezone VARCHAR(50) DEFAULT 'UTC'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    lead_employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    project_code VARCHAR(20),
    is_confidential BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    technical_stack TEXT,
    notes TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    performed_by INTEGER REFERENCES employees(id),
    duration_minutes INTEGER,
    quality_score INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assignment_start DATE,
    assignment_end DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON task_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON tasks TO app_user;
GRANT SELECT ON task_logs TO app_user;
GRANT SELECT ON project_assignments TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;

ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN confluence_space_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_frequency_months INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_prototype BOOLEAN;

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feature_flag_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN architecture_document_ref VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_technical_debt BOOLEAN;
ALTER TABLE tasks ADD COLUMN debt_repayment_date DATE;
ALTER TABLE tasks ADD COLUMN last_tested_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN automation_script_ref VARCHAR(255);
ALTER TABLE tasks ADD COLUMN error_rate_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE tasks ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN impact_level VARCHAR(20);