DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    location TEXT,
    budget NUMERIC(15, 2),
    head_of_dept_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name TEXT,
    hours_allocated INTEGER
);

DROP ROLE IF EXISTS analyst_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
DROP ROLE IF EXISTS manager_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL ON users TO manager_user;
GRANT ALL ON departments TO manager_user;
GRANT ALL ON employees TO manager_user;
GRANT ALL ON projects TO manager_user;
GRANT ALL ON tasks TO manager_user;
GRANT ALL ON task_comments TO manager_user;
GRANT ALL ON project_assignments TO manager_user;

ALTER TABLE users ADD COLUMN phone_extension TEXT;
ALTER TABLE users ADD COLUMN department_code TEXT;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE users ADD COLUMN security_level INTEGER;

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN office_building TEXT;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE departments ADD COLUMN manager_email TEXT;
ALTER TABLE departments ADD COLUMN mailing_list TEXT;
ALTER TABLE departments ADD COLUMN virtual_meeting_link TEXT;
ALTER TABLE departments ADD COLUMN accounting_code TEXT;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN citizenship TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN permanent_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone TEXT;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN external_reference TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology TEXT;
ALTER TABLE projects ADD COLUMN secondary_technology TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;

INSERT INTO users (username, email) VALUES ('admin_root', 'root@company.com');
INSERT INTO departments (dept_name) VALUES ('Engineering');
INSERT INTO employees (first_name, last_name, hire_date) VALUES ('John', 'Doe', '2023-01-01');
INSERT INTO projects (project_name) VALUES ('Alpha migration');
INSERT INTO tasks (title, project_id) VALUES ('Initial Database Schema', 1);
INSERT INTO task_comments (comment_text, task_id, user_id) VALUES ('Completed first phase', 1, 1);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');