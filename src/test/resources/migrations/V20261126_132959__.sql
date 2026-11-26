DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_id INTEGER,
    manager_name TEXT,
    description TEXT,
    metadata_info TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    notes TEXT,
    internal_ref VARCHAR(50)
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority SMALLINT CHECK (priority >= 1 AND priority <= 5),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_estimated FLOAT,
    actual_hours FLOAT,
    completion_percentage SMALLINT DEFAULT 0,
    category VARCHAR(50),
    tags TEXT,
    owner_id INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    resolution_details TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    role_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage SMALLINT DEFAULT 100,
    project_code VARCHAR(50),
    client_name VARCHAR(200),
    contract_type VARCHAR(50),
    billing_rate NUMERIC(10, 2),
    access_level VARCHAR(20),
    created_by VARCHAR(50),
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
INSERT INTO departments (name, code, budget, description) VALUES ('Engineering', 'ENG', 500000.00, 'Core development team');
INSERT INTO departments (name, code, budget, description) VALUES ('Human Resources', 'HR', 100000.00, 'Talent acquisition and operations');
INSERT INTO departments (name, code, budget, description) VALUES ('Finance', 'FIN', 250000.00, 'Accounting and budget control');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', 2, 'Recruiter');
INSERT INTO employee_tasks (employee_id, title, priority, status) VALUES (1, 'Refactor Auth Module', 1, 'in-progress');
INSERT INTO employee_tasks (employee_id, title, priority, status) VALUES (1, 'Write Documentation', 3, 'pending');
INSERT INTO project_assignments (employee_id, department_id, role_name, project_code) VALUES (1, 1, 'Tech Lead', 'PROJ-001');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN gl_account_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employee_tasks ADD COLUMN root_cause_analysis TEXT;
ALTER TABLE employee_tasks ADD COLUMN quality_score SMALLINT;
ALTER TABLE employee_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN test_coverage_pct FLOAT;
ALTER TABLE employee_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN confluence_link TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN discount_pct FLOAT;
ALTER TABLE project_assignments ADD COLUMN penalty_terms TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approver_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(5);