DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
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
    is_full_time BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocation NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50) DEFAULT 'TODO',
    complexity_level INTEGER CHECK (complexity_level BETWEEN 1 AND 10)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(status, actual_hours) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN previous_salary INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN travel_allowance INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN q_a_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN log_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN security_policy_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN feature_flag_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;