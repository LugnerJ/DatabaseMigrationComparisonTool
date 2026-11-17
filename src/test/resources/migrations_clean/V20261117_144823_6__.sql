DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'employed'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_body TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN tag_list VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN next_review_date DATE;

ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN code_review_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN work_item_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_file_location VARCHAR(500);
ALTER TABLE tasks ADD COLUMN incident_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN author_id INTEGER REFERENCES employees(id);