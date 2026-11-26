DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS api_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT DEFAULT 1,
    office_location VARCHAR(100)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    floor_number INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority_level INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated INT,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE api_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;
GRANT SELECT, INSERT ON task_comments TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;
GRANT SELECT, INSERT, UPDATE ON projects TO api_user;
GRANT SELECT ON employees TO api_user;

INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Alice', 'Smith', 'alice@company.com', 'Building A');
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Bob', 'Jones', 'bob@company.com', 'Building B');
INSERT INTO departments (dept_name, budget, floor_number) VALUES ('Engineering', 500000.00, 3);
INSERT INTO projects (project_name, dept_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Database Schema Setup', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN priority_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN compliance_level INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE departments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN urgent_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN original_message_id INT;
ALTER TABLE task_comments ADD COLUMN system_log_entry BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_start_date DATE;
ALTER TABLE project_members ADD COLUMN access_end_date DATE;
ALTER TABLE project_members ADD COLUMN remote_access_allowed BOOLEAN DEFAULT TRUE;