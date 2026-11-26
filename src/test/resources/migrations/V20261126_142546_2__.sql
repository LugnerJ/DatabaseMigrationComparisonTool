DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON employees TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal_percentage INTEGER;
ALTER TABLE projects ADD COLUMN support_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN verification_step_count INTEGER;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;