DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_role VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments, employees, team_members, projects, tasks, task_comments, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, projects, tasks TO staff_user;
GRANT INSERT ON task_comments TO staff_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (department_name, location, budget) VALUES ('Human Resources', 'Building C', 150000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'Active');

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Beta Campaign', '2023-06-01', '2023-12-01', 2, 3);

INSERT INTO tasks (project_id, title, description, priority_level, estimated_hours, status) VALUES (1, 'Database Migration', 'Migrate old records', 1, 40, 'Open');
INSERT INTO tasks (project_id, title, description, priority_level, estimated_hours, status) VALUES (1, 'API Documentation', 'Update Swagger docs', 3, 20, 'InProgress');
INSERT INTO tasks (project_id, title, description, priority_level, estimated_hours, status) VALUES (2, 'Social Media Post', 'Launch campaign', 2, 10, 'Open');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the database migration process.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'I have reviewed the schema, looks good.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Need more time for the documentation.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Make sure to check the branding guidelines.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE team_members ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN closed_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE team_members ADD COLUMN skills TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);