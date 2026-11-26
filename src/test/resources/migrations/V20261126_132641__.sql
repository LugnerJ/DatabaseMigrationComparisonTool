DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT ON audit_logs TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building D', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Building E', 300000.00);

INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22');
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2019-11-02');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (11, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 2);

INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, status) VALUES (1, 10, 101, 'Setup Servers', 'Provision AWS instances', '2023-02-01', 'Done');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, status) VALUES (2, 10, 103, 'Database Migration', 'Migrate data from legacy', '2023-03-01', 'In Progress');

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 101, 'Servers are ready');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 2, 103, 'Started the extraction phase');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN details TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN job_title VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN budget_approval_date DATE;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN original_text TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(500);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN system_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_date DATE;
ALTER TABLE departments ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_phase_date DATE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE audit_logs ADD COLUMN request_duration_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;