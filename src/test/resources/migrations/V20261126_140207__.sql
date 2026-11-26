DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_code VARCHAR(20),
    established_date DATE,
    contact_email TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email_address TEXT UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_level INTEGER,
    job_title TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    total_budget NUMERIC(15, 2),
    status_tag TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned TEXT,
    start_date DATE
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type TEXT,
    user_identity TEXT,
    table_name TEXT,
    affected_id INTEGER,
    timestamp_recorded TIMESTAMP,
    additional_details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON departments TO analyst;
GRANT SELECT ON employees TO analyst;
GRANT SELECT ON projects TO analyst;
GRANT SELECT ON project_tasks TO analyst;
GRANT SELECT ON project_assignments TO analyst;
GRANT SELECT ON audit_logs TO analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', '2010-01-01', 'eng@corp.com');
INSERT INTO departments VALUES (2, 'Research', 'Building B', 'RES-002', '2012-05-15', 'res@corp.com');
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 'MKT-003', '2015-09-20', 'mkt@corp.com');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@corp.com', '2020-01-10', 1, 5, 'Senior Engineer', TRUE, NULL);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@corp.com', '2021-03-12', 1, 3, 'Junior Developer', TRUE, 101);
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2024-12-31', 1, 101, 50000.00, 'In Progress');
INSERT INTO project_tasks VALUES (1001, 500, 'Setup Server', 102, '2023-06-01', FALSE, 40);
INSERT INTO project_assignments VALUES (1, 500, 102, 'Developer', '2023-01-01');
INSERT INTO audit_logs VALUES (1, 'CREATE', 'admin', 'projects', 500, CURRENT_TIMESTAMP, 'Initial setup');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(15);
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_reference_id TEXT;
ALTER TABLE projects ADD COLUMN security_classification INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE departments ADD COLUMN facility_manager_name TEXT;
ALTER TABLE departments ADD COLUMN operation_hours TEXT;
ALTER TABLE departments ADD COLUMN fire_safety_zone TEXT;
ALTER TABLE departments ADD COLUMN parking_availability BOOLEAN;
ALTER TABLE departments ADD COLUMN secondary_location_code TEXT;
ALTER TABLE departments ADD COLUMN network_subnet TEXT;
ALTER TABLE departments ADD COLUMN primary_server_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_source_ip TEXT;
ALTER TABLE audit_logs ADD COLUMN request_user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE audit_logs ADD COLUMN processing_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code TEXT;
ALTER TABLE audit_logs ADD COLUMN retry_attempt_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_indicator BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_group_name TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN technical_debt_indicator BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN version_number TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_indicator BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN team_name TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_cycle_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;