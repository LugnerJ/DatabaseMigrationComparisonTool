DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    performance_rating INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    task_type VARCHAR(50)
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    row_id INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(20);

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);

ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN session_user_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN change_type VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN previous_value TEXT;
ALTER TABLE audit_logs ADD COLUMN new_value TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_score INTEGER;