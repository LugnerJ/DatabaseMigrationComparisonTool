DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS view_only_role;
DROP ROLE IF EXISTS user_manager_1;
DROP ROLE IF EXISTS user_editor_1;
DROP ROLE IF EXISTS user_viewer_1;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority SMALLINT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    role_description VARCHAR(200)
);

CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE ROLE view_only_role;

CREATE USER user_manager_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_editor_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_viewer_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO user_manager_1;
GRANT editor_role TO user_editor_1;
GRANT view_only_role TO user_viewer_1;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks, task_comments, projects, project_assignments TO editor_role;
GRANT SELECT ON TABLE departments, employees, projects, tasks, project_assignments TO view_only_role;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 1, 85000);

INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha', 50000, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Beta', 75000, '2023-02-01', 3);

INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Database Schema Design', 1, 'In Progress', 1);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'API Documentation', 2, 'Pending', 3);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'Campaign Strategy', 1, 'Not Started', 3);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial migration script finalized', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Reviewing constraints', 3);

INSERT INTO project_assignments (project_id, employee_id, hours_allocated, role_description) VALUES (1, 1, 40, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, role_description) VALUES (1, 3, 20, 'Consultant');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, role_description) VALUES (2, 3, 30, 'Lead');

ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE employees ADD COLUMN hire_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment_date DATE;
ALTER TABLE tasks ADD COLUMN last_review_date DATE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN definition_of_done VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(64)