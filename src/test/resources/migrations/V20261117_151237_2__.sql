DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS editor_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INT DEFAULT 1
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_score INT,
    project_manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INT,
    difficulty_rating INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES employees(emp_id),
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    hours_allocated INT
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON task_comments TO report_user;
GRANT SELECT ON project_assignments TO report_user;

GRANT SELECT, INSERT, UPDATE ON tasks TO editor_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO editor_user;
GRANT SELECT ON projects TO editor_user;

ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(5);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN last_modified_by INT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN task_description SET DATA TYPE TEXT;
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN priority_score TO internal_priority;
ALTER TABLE tasks RENAME COLUMN difficulty_rating TO complexity_index;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN has_external_auditor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN sprint_length_weeks INT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE tasks ADD COLUMN actual_hours DECIMAL(5, 2);
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead_role BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE employees ALTER COLUMN role_level SET DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_assigned SET NOT NULL;