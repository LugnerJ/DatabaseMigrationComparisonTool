DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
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
    role_description TEXT,
    assigned_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'Building B', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 150000.00, 'Building C', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000, TRUE);
INSERT INTO employees VALUES (3, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2019-06-10', 70000, TRUE);

INSERT INTO projects VALUES (101, 'Alpha', 'Primary R&D', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects VALUES (102, 'Beta', 'Customer Outreach', '2023-02-01', '2023-08-01', 2, 3);

INSERT INTO tasks VALUES (1001, 101, 'Schema Design', 'IN_PROGRESS', 2, '2023-05-01 17:00:00', 40);
INSERT INTO tasks VALUES (1002, 101, 'Query Optimization', 'PENDING', 1, '2023-06-01 17:00:00', 20);
INSERT INTO tasks VALUES (1003, 102, 'Content Creation', 'COMPLETED', 3, '2023-04-15 17:00:00', 10);

INSERT INTO task_comments VALUES (1, 1001, 2, 'Starting the design phase', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 1001, 1, 'Looks good, proceed', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (3, 1003, 3, 'Task finished early', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 101, 2, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 102, 3, 'Manager', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees RENAME COLUMN active TO status_active;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE tasks RENAME COLUMN status TO task_status;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_description TO role_title;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE tasks ALTER COLUMN estimated_hours TYPE NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_region VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN mention_list VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN icebox BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(10);
ALTER TABLE employees ADD COLUMN mobile_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN access_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN duration_days INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN onboarding_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE task_comments ADD COLUMN priority_flag INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_size_kb INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN response_time_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(3, 2);