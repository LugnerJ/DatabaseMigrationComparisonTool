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
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'Lead Developer');

INSERT INTO projects (project_name, start_date, end_date, priority, department_id)
VALUES ('Migration Alpha', '2023-01-01', '2024-12-31', 1, 1);

INSERT INTO tasks (project_id, title, description, assigned_to, status, due_date)
VALUES (1, 'Setup Database', 'Configure schema and constraints', 1, 'In Progress', '2023-12-01 17:00:00+00');

INSERT INTO task_comments (task_id, author_id, content)
VALUES (1, 1, 'Initial migration script prepared');

INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated)
VALUES (1, 1, 'Tech Lead', 160);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_code UUID DEFAULT gen_random_uuid();
ALTER TABLE tasks ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN icebox_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_size_kb INTEGER;
ALTER TABLE project_assignments ADD COLUMN bench_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_control_list VARCHAR(255);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN leave_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN office_location VARCHAR(100)