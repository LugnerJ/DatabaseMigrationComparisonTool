DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS report_viewer;
DROP ROLE IF EXISTS data_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority SMALLINT DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

GRANT SELECT, INSERT, UPDATE ON departments TO data_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO data_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO data_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO data_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_bio TEXT;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(5, 1);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN billing_client_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN submission_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;
ALTER TABLE project_assignments ADD COLUMN exit_date DATE;
ALTER TABLE departments ADD COLUMN color_label VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_reference_id INTEGER;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE departments ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_residency_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN resolution_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_allocation_percentage NUMERIC(5, 2);