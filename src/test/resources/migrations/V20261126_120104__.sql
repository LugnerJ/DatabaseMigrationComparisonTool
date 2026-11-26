DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    preferences TEXT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    priority INTEGER
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 1500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Austin', 800000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Boston', 3000000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 120000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 115000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 95000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (3, 'David', 'Wilson', 'david@company.com', 85000, 'Active');

INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Apollo', '2023-01-01', '2024-01-01', 1, 'In Progress');
INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Zeus', '2023-06-01', '2024-06-01', 2, 'Planning');
INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Titan', '2024-01-01', '2025-01-01', 3, 'Not Started');

INSERT INTO tasks (project_id, title, description, due_date, estimated_hours, priority) VALUES (1, 'Database Schema Design', 'Design the relational structure', '2023-02-01', 40, 1);
INSERT INTO tasks (project_id, title, description, due_date, estimated_hours, priority) VALUES (1, 'API Implementation', 'Develop REST endpoints', '2023-03-01', 80, 1);
INSERT INTO tasks (project_id, title, description, due_date, estimated_hours, priority) VALUES (2, 'Market Research', 'Analyze competitor trends', '2023-07-01', 20, 2);

INSERT INTO team_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO team_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO team_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, employee_id) VALUES (3, 3);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Schema design looks solid.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Starting the API work now.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocation INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE team_members ADD COLUMN join_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN director_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE team_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE team_members ADD COLUMN department_override_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_score NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN sponsor_employee_id INTEGER;