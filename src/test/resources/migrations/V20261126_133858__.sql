DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    position_title VARCHAR(100),
    reports_to INTEGER,
    office_room VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    manager_employee_id INTEGER REFERENCES employee_details(employee_id),
    phase VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employee_details(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER,
    notes TEXT,
    created_by VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE,
    hours_per_week INTEGER,
    is_primary BOOLEAN DEFAULT TRUE,
    access_level VARCHAR(20)
);
CREATE TABLE system_audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    affected_table VARCHAR(100),
    user_performed VARCHAR(100),
    timestamp_val TIMESTAMP,
    ip_address VARCHAR(45),
    status_code INTEGER,
    detail_message TEXT,
    session_id VARCHAR(100),
    execution_time_ms INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT INSERT ON system_audit_logs TO application_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN github_repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_hourly INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN environment_name VARCHAR(50)