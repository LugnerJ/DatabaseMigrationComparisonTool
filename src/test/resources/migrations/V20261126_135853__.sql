DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_by VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000, 'Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 2, 70000, 'Analyst');

INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, status) VALUES (501, 'Migration Project', '2023-01-01', '2023-12-31', 101, 'Ongoing');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, status) VALUES (502, 'Brand Overhaul', '2023-02-01', '2023-06-01', 103, 'Completed');

INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, priority, estimated_hours) VALUES (1001, 501, 'Schema Design', 101, 1, 40);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, priority, estimated_hours) VALUES (1002, 501, 'Data Migration', 102, 1, 80);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, priority, estimated_hours) VALUES (1003, 502, 'Market Analysis', 103, 2, 60);

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role, joined_at) VALUES (5001, 501, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role, joined_at) VALUES (5002, 501, 102, 'Developer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role, joined_at) VALUES (5003, 502, 103, 'Project Lead', '2023-02-01');

INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INSERT', 'departments', 'admin', 'Inserted core departments');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Onboarded core staff');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INSERT', 'projects', 'admin', 'Initiated new projects');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_id INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN process_id INTEGER;
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN review_notes TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN requires_badge BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_bracket VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN assignee_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN message_payload TEXT;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN log_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE projects ADD COLUMN vendor_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN priority_log_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN seniority_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE departments ADD COLUMN fire_safety_check DATE;
ALTER TABLE audit_logs ADD COLUMN thread_id INTEGER;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_management_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN log_checksum VARCHAR(64);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN acoustic_rating VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(100)