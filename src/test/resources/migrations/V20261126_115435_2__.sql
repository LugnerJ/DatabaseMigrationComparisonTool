DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS dev_user;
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
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    years_of_service INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50),
    table_affected VARCHAR(50),
    change_summary TEXT
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_score INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN resource_requirements TEXT;
ALTER TABLE projects ADD COLUMN hardware_allocated_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);

ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN total_staff_count INTEGER;
ALTER TABLE departments ADD COLUMN office_floor_number INTEGER;
ALTER TABLE departments ADD COLUMN department_color_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN annual_audit_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_access BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_software_suite VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE departments ADD COLUMN cafeteria_subscription_id INTEGER;
ALTER TABLE departments ADD COLUMN security_group_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_utilization_rate FLOAT;
ALTER TABLE project_tasks ADD COLUMN completion_verification_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20);

ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_source_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN row_data_before TEXT;
ALTER TABLE audit_logs ADD COLUMN row_data_after TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id UUID;
ALTER TABLE audit_logs ADD COLUMN database_node_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN is_archived BOOLEAN;