DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(50),
    cost_center INTEGER,
    floor_number INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(255),
    social_security_number VARCHAR(20),
    bonus_percentage FLOAT,
    office_room VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    lead_developer_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    is_billable BOOLEAN DEFAULT TRUE,
    contract_number VARCHAR(100)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    notes TEXT,
    dependency_task_id INTEGER,
    estimated_cost INTEGER,
    priority_label VARCHAR(20),
    category VARCHAR(50),
    milestone_id INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    cost_rate_multiplier FLOAT,
    reporting_line_manager VARCHAR(255),
    is_external BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    user_performed VARCHAR(100),
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    record_id INTEGER,
    details TEXT,
    ip_address VARCHAR(45),
    severity_level INTEGER,
    action_type VARCHAR(20),
    is_archived BOOLEAN DEFAULT FALSE,
    source_module VARCHAR(50),
    session_id VARCHAR(100)
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN tier_level INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN bug_tracking_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'HQ');
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john@example.com');
INSERT INTO projects (title, status) VALUES ('Project Alpha', 'In Progress');
INSERT INTO tasks (title, project_id) VALUES ('Initial Setup', 1);
INSERT INTO audit_logs (event_name, user_performed) VALUES ('Init', 'admin');