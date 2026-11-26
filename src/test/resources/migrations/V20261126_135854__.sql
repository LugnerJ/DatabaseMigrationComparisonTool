DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects TO manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (project_id, project_name, dept_id, priority_level) VALUES (5001, 'Cloud Migration', 1, 1);
INSERT INTO projects (project_id, project_name, dept_id, priority_level) VALUES (5002, 'Brand Refresh', 2, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9001, 5001, 'Setup Servers', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9002, 5001, 'Data Backup', 'In-Progress');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 9001, 101, 'Initial setup started');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, allocation_percentage) VALUES (1, 5001, 101, 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN role_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN cost_impact NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN conference_room_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(5,1);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history_json TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(20)