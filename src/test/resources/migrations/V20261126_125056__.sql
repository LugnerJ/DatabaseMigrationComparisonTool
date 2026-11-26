DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_staffing;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    internal_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 1,
    department_head VARCHAR(100),
    client_contact VARCHAR(100),
    project_description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staffing (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    headcount_limit INTEGER,
    budget_center_code VARCHAR(20),
    created_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hired_date DATE,
    department_id INTEGER REFERENCES department_staffing(dept_id),
    base_salary_grade INTEGER,
    contract_type VARCHAR(50),
    is_full_time BOOLEAN,
    emergency_contact_phone VARCHAR(50),
    office_building VARCHAR(50),
    security_clearance_level INTEGER,
    last_review_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(id),
    task_name VARCHAR(200) NOT NULL,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    status_code VARCHAR(20),
    assigned_by_user VARCHAR(100),
    notes TEXT,
    milestone_marker BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    dependencies_task_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_assignment VARCHAR(100),
    allocated_percentage INTEGER,
    start_assignment DATE,
    end_assignment DATE,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    affected_table VARCHAR(50),
    row_identifier INTEGER,
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON project_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_records TO project_manager;
GRANT SELECT ON department_staffing TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON project_metadata TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON department_staffing TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS metadata_checksum VARCHAR(64);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS regional_code VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS classification_tag VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS last_audited_by VARCHAR(100);

ALTER TABLE employee_records ADD COLUMN IF NOT EXISTS social_security_fragment VARCHAR(4);
ALTER TABLE employee_records ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN IF NOT EXISTS remote_worker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_records ADD COLUMN IF NOT EXISTS hardware_asset_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN IF NOT EXISTS certifications_held TEXT;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS iteration_sprint_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blockers_identified TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS peer_review_required BOOLEAN DEFAULT TRUE;

ALTER TABLE department_staffing ADD COLUMN IF NOT EXISTS parent_department_id INTEGER;
ALTER TABLE department_staffing ADD COLUMN IF NOT EXISTS financial_reporting_group VARCHAR(50);
ALTER TABLE department_staffing ADD COLUMN IF NOT EXISTS iso_certification_status VARCHAR(20);
ALTER TABLE department_staffing ADD COLUMN IF NOT EXISTS site_manager_name VARCHAR(150);
ALTER TABLE department_staffing ADD COLUMN IF NOT EXISTS internal_fax_number VARCHAR(20);

ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS application_source VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS execution_time_ms INTEGER;

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_approval_ts TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS client_billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS flex_time_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS shift_identifier VARCHAR(10);

INSERT INTO department_staffing (dept_name, office_location, headcount_limit, budget_center_code) VALUES ('Engineering', 'Building A', 50, 'ENG-001');
INSERT INTO department_staffing (dept_name, office_location, headcount_limit, budget_center_code) VALUES ('Human Resources', 'Building B', 10, 'HR-001');
INSERT INTO department_staffing (dept_name, office_location, headcount_limit, budget_center_code) VALUES ('Marketing', 'Building C', 25, 'MKT-001');
INSERT INTO department_staffing (dept_name, office_location, headcount_limit, budget_center_code) VALUES ('Operations', 'Building A', 30, 'OPS-001');
INSERT INTO department_staffing (dept_name, office_location, headcount_limit, budget_center_code) VALUES ('Finance', 'Building D', 15, 'FIN-001');

INSERT INTO project_metadata (project_code, internal_name, start_date, budget_allocation) VALUES ('PRJ-2024-001', 'Cloud Infrastructure', '2024-01-01', 500000.00);
INSERT INTO project_metadata (project_code, internal_name, start_date, budget_allocation) VALUES ('PRJ-2024-002', 'Mobile App Refactor', '2024-02-15', 250000.00);
INSERT INTO project_metadata (project_code, internal_name, start_date, budget_allocation) VALUES ('PRJ-2024-003', 'Security Audit', '2024-03-01', 120000.00);
INSERT INTO project_metadata (project_code, internal_name, start_date, budget_allocation) VALUES ('PRJ-2024-004', 'Employee Portal', '2024-04-10', 80000.00);
INSERT INTO project_metadata (project_code, internal_name, start_date, budget_allocation) VALUES ('PRJ-2024-005', 'Legacy Cleanup', '2024-05-05', 45000.00);

INSERT INTO employee_records (full_name, email_address, hired_date, department_id) VALUES ('John Doe', 'john.doe@corp.com', '2020-01-01', 1);
INSERT INTO employee_records (full_name, email_address, hired_date, department_id) VALUES ('Jane Smith', 'jane.smith@corp.com', '2021-06-15', 1);
INSERT INTO employee_records (full_name, email_address, hired_date, department_id) VALUES ('Alice Johnson', 'alice.j@corp.com', '2019-11-20', 2);
INSERT INTO employee_records (full_name, email_address, hired_date, department_id) VALUES ('Bob Brown', 'bob.b@corp.com', '2022-03-10', 3);
INSERT INTO employee_records (full_name, email_address, hired_date, department_id) VALUES ('Charlie Davis', 'charlie.d@corp.com', '2023-01-05', 4)