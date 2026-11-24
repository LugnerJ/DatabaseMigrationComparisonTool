DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    dept_code CHAR(5)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    is_contractor BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    lead_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    effort_hours INTEGER,
    task_type VARCHAR(50),
    complexity_score INTEGER,
    dependency_task_id INTEGER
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
    assignment_start DATE,
    assignment_end DATE
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO departments (dept_id, dept_name, dept_location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (dept_id, dept_name, dept_location, budget, dept_code) VALUES (2, 'Marketing', 'Building B', 250000.00, 'MKT01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 72000.00, 2, 'Marketing Lead');
INSERT INTO projects (project_id, project_name, start_date, end_date, project_status, lead_id, priority, budget_allocated) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 'In-Progress', 101, 1, 150000.00);
INSERT INTO tasks (task_id, project_id, task_name, due_date, assigned_to, effort_hours, complexity_score) VALUES (1001, 501, 'Database Schema Setup', '2023-02-15', 101, 40, 5);
INSERT INTO tasks (task_id, project_id, task_name, due_date, assigned_to, effort_hours, complexity_score) VALUES (1002, 501, 'Security Review', '2023-03-01', 101, 20, 8);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 1001, 101, 'Database schema finalized.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_start, allocation_percentage) VALUES (8001, 501, 101, 'Primary Developer', '2023-01-01', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_start, allocation_percentage) VALUES (8002, 501, 102, 'Project Coordinator', '2023-01-01', 50);
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1001;
DELETE FROM task_comments WHERE comment_id = 9001 AND FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_manager_approval BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, dept_location, budget, dept_code) VALUES (3, 'HR', 'Building C', 150000.00, 'HR001');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', '2022-05-10', 65000.00, 3, 'HR Specialist');
INSERT INTO projects (project_id, project_name, start_date, project_status, lead_id, priority) VALUES (502, 'Onboarding Refresh', '2023-06-01', 'Planned', 103, 2);
UPDATE projects SET phase_name = 'Initiation' WHERE project_id = 502;
UPDATE tasks SET notes = 'Review HR guidelines' WHERE task_id = 1002;
UPDATE employees SET office_number = 'A-101' WHERE emp_id = 101;
UPDATE employees SET office_number = 'B-202' WHERE emp_id = 102;
UPDATE employees SET office_number = 'C-303' WHERE emp_id = 103;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
INSERT INTO tasks (task_id, project_id, task_name, due_date, assigned_to, effort_hours, complexity_score, is_blocked) VALUES (1003, 502, 'Policy Drafting', '2023-07-15', 103, 30, 4, TRUE);
UPDATE tasks SET is_blocked = FALSE WHERE task_id = 1003;
UPDATE departments SET is_virtual = TRUE WHERE dept_name = 'Marketing';
UPDATE projects SET phase_name = 'Execution' WHERE project_id = 501;
UPDATE project_assignments SET project_manager_approval = TRUE WHERE assignment_id = 8001;
UPDATE employees SET emergency_contact = 'N/A' WHERE emp_id = 101;
UPDATE employees SET emergency_contact = 'None' WHERE emp_id = 102;
UPDATE employees SET emergency_contact = 'Unknown' WHERE emp_id = 103;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50) DEFAULT 'English';
ALTER TABLE projects ADD COLUMN region VARCHAR(50) DEFAULT 'North America';
ALTER TABLE tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
UPDATE departments SET region_code = 'NA' WHERE dept_id IN (1, 2, 3);
UPDATE employees SET preferred_language = 'English' WHERE emp_id IN (101, 102, 103);
UPDATE projects SET region = 'EMEA' WHERE project_id = 502;
UPDATE tasks SET archive_status = TRUE WHERE task_id = 1001;
UPDATE task_comments SET comment_text = 'Comment updated for history' WHERE comment_id = 9001;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN last_reviewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
UPDATE departments SET head_count_limit = 50 WHERE dept_id = 1;
UPDATE departments SET head_count_limit = 30 WHERE dept_id = 2;
UPDATE departments SET head_count_limit = 10 WHERE dept_id = 3;
UPDATE employees SET birth_date = '1990-05-20' WHERE emp_id = 101;
UPDATE employees SET birth_date = '1992-08-15' WHERE emp_id = 102;
UPDATE employees SET birth_date = '1985-11-02' WHERE emp_id = 103;
UPDATE projects SET risk_factor = 2 WHERE project_id = 501;
UPDATE projects SET risk_factor = 1 WHERE project_id = 502;
UPDATE tasks SET last_reviewed_at = CURRENT_TIMESTAMP WHERE task_id = 1002;
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN status_code INTEGER DEFAULT 1;
UPDATE employees SET status = 'Active' WHERE emp_id IN (101, 102, 103);
UPDATE projects SET category = 'Technical' WHERE project_id = 501;
UPDATE projects SET category = 'Administrative' WHERE project_id = 502;
UPDATE departments SET division_name = 'Corporate' WHERE dept_id IN (1, 2, 3);
UPDATE task_comments SET status_code = 2 WHERE comment_id = 9001;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
UPDATE projects SET project_manager_email = 'pm@corp.com' WHERE project_id = 501;
UPDATE projects SET project_manager_email = 'admin@corp.com' WHERE project_id = 502;
UPDATE tasks SET recurrence_interval = 'None' WHERE task_id IN (1001, 1002, 1003);
UPDATE departments SET parent_dept_id = 1 WHERE dept_id = 3;
ALTER TABLE employees ADD COLUMN access_key_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN comment_field TEXT;
UPDATE projects SET target_audience = 'Internal' WHERE project_id = 501;
UPDATE projects SET target_audience = 'External' WHERE project_id = 502;
UPDATE tasks SET sequence_order = 1 WHERE task_id = 1001;
UPDATE tasks SET sequence_order = 2 WHERE task_id = 1002;
UPDATE tasks SET sequence_order = 3 WHERE task_id = 1003;
UPDATE project_assignments SET comment_field = 'Full capacity' WHERE assignment_id = 8001;
UPDATE project_assignments SET comment_field = 'Part-time' WHERE assignment_id = 8002;
COMMIT;