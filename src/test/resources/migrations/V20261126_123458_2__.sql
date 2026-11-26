DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    contact_email VARCHAR(255),
    description TEXT
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    email_address VARCHAR(255),
    phone_number VARCHAR(20),
    job_title VARCHAR(100),
    manager_id INTEGER,
    date_of_birth DATE,
    nationality VARCHAR(50),
    is_full_time BOOLEAN
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    project_owner VARCHAR(100),
    project_status VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    actual_spend NUMERIC(15, 2),
    documentation_url VARCHAR(500),
    tags VARCHAR(255)
);
CREATE TABLE project_meta (
    meta_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(100),
    key_value TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    created_by VARCHAR(100),
    version_number INTEGER,
    is_sensitive BOOLEAN
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    completion_percentage INTEGER,
    priority VARCHAR(20),
    task_type VARCHAR(50),
    reviewed_by VARCHAR(100),
    is_recurring BOOLEAN,
    frequency_days INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE,
    allocation_percentage INTEGER,
    notes TEXT,
    is_lead BOOLEAN,
    approval_status VARCHAR(50),
    approved_by VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_meta TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON employee_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, 'Jane Doe', '2020-01-01', TRUE, 'US-01', 'eng@corp.com', 'Core engineering department');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, 'John Smith', '2021-05-15', TRUE, 'US-02', 'mkt@corp.com', 'Advertising and branding');
INSERT INTO employees VALUES (101, 'Alice', 'Engineer', 1, '2022-03-10', 85000.00, 'alice@corp.com', '555-0101', 'Lead Developer', NULL, '1990-01-01', 'USA', TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Developer', 1, '2023-01-15', 70000.00, 'bob@corp.com', '555-0102', 'Junior Developer', 101, '1995-05-05', 'CAN', TRUE);
INSERT INTO projects VALUES (10, 'Alpha Platform', '2023-06-01', '2024-06-01', 1, 1, 'Alice Engineer', 'In Progress', 100000.00, 25000.00, 'https://wiki.corp.com/alpha', 'infrastructure,critical');
INSERT INTO project_meta VALUES (1, 10, 'deployment_env', 'production', '2023-06-01 09:00:00', '2023-06-01 09:00:00', 'system', 1, FALSE);
INSERT INTO employee_tasks VALUES (500, 102, 'Refactor API handlers', '2023-07-01', '2023-07-15', 50, 'High', 'Backend', 'Alice Engineer', FALSE, 0);
INSERT INTO project_assignments VALUES (1000, 10, 102, 'Backend Developer', '2023-06-01', '2024-06-01', 100, 'Main assignment', TRUE, 'Approved', 'Jane Doe');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN requires_vpn BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN server_cluster VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_channel VARCHAR(50);
ALTER TABLE projects ADD COLUMN feedback_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_wiki_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN accounting_unit VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN allows_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN core_business_hours_start TIME;
ALTER TABLE departments ADD COLUMN core_business_hours_end TIME;
ALTER TABLE departments ADD COLUMN printer_ip_range VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_meeting_point VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE employee_tasks ADD COLUMN needs_verification BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE employee_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN developer_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_hours_limit FLOAT;
ALTER TABLE project_assignments ADD COLUMN is_remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN vacation_notice_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN internal_project_charge_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_assignments ADD COLUMN preferred_meeting_time TIME;
ALTER TABLE project_assignments ADD COLUMN equipment_assigned_ids VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN software_access_list TEXT;
ALTER TABLE project_assignments ADD COLUMN mandatory_training_completed BOOLEAN DEFAULT FALSE;