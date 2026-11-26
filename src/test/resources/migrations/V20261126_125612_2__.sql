DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(500),
    description TEXT,
    status VARCHAR(50) DEFAULT 'open',
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (dept_id, dept_name, location_city, budget) VALUES (1, 'Engineering', 'Berlin', 500000);
INSERT INTO departments (dept_id, dept_name, location_city, budget) VALUES (2, 'Design', 'Paris', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (50, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 101);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, status) VALUES (1000, 50, 102, 'Setup VPC', 'Configure network infrastructure for cloud migration', 'in-progress');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1000, 102, 'Initial setup started');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(200);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE tasks ADD COLUMN time_spent_hours INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(200);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN go_live_date DATE;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;