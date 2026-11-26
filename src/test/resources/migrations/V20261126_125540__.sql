DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    contact_email VARCHAR(255),
    office_floor INTEGER,
    building_code VARCHAR(10),
    audit_log TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5),
    years_of_experience INTEGER,
    certifications TEXT,
    skills TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    project_manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    client_name VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_date DATE,
    tags TEXT,
    version_id VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    priority VARCHAR(20),
    description TEXT,
    notes TEXT,
    dependency_task_id INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    phase_name VARCHAR(50),
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    reaction_count INTEGER DEFAULT 0,
    is_internal BOOLEAN DEFAULT TRUE,
    reply_to_comment_id INTEGER,
    sentiment_score NUMERIC(3, 2),
    flagged_for_review BOOLEAN DEFAULT FALSE,
    visibility_scope VARCHAR(50),
    metadata_info TEXT,
    archived_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    access_level VARCHAR(20),
    work_location VARCHAR(100),
    contract_ref VARCHAR(50),
    shift_hours VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE,
    supervisor_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE ROLE manager_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;
GRANT SELECT ON project_assignments TO dev_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_hash VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN training_requirements TEXT;
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN device_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN response_time_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN emergency_contact_num VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE tasks ADD COLUMN performance_impact TEXT;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN latency_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_clearance_code VARCHAR(20)