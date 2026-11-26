DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT manager_role TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building E', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000.00, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Johnson', 'bob@example.com', 85000.00, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 75000.00, 'UX Designer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'David', 'Davis', 'david@example.com', 65000.00, 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Eve', 'Evans', 'eve@example.com', 70000.00, 'Sales Rep');

INSERT INTO projects (name, description, start_date, status) VALUES ('Project Alpha', 'Next gen platform', '2023-01-01', 'Active');
INSERT INTO projects (name, description, start_date, status) VALUES ('Project Beta', 'Mobile App', '2023-03-01', 'Planning');
INSERT INTO projects (name, description, start_date, status) VALUES ('Project Gamma', 'Legacy Refactor', '2023-06-01', 'Active');

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Architecture Design', '2023-02-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'MVP Launch', '2023-05-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Design Phase', '2023-04-01');

INSERT INTO project_tasks (milestone_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Database Schema', 1, 40);
INSERT INTO project_tasks (milestone_id, assigned_to, title, priority, estimated_hours) VALUES (1, 2, 'API Skeleton', 2, 80);
INSERT INTO project_tasks (milestone_id, assigned_to, title, priority, estimated_hours) VALUES (2, 1, 'Unit Testing', 1, 20);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Starting on the schema migration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks good, please finalize.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Still working on endpoints.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'UI Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE project_milestones ADD COLUMN description TEXT;