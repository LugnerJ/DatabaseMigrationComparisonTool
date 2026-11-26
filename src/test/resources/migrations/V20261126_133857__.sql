DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    performance_rating INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated INT,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INT,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_name VARCHAR(50),
    hours_allocated INT
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 500000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 1500000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, 90000);

INSERT INTO projects (title, status, budget_allocated, department_id) VALUES ('Cloud Migration', 'In Progress', 1000000, 1);
INSERT INTO projects (title, status, budget_allocated, department_id) VALUES ('Social Media Campaign', 'Planning', 500000, 2);
INSERT INTO projects (title, status, budget_allocated, department_id) VALUES ('Employee Portal', 'Review', 200000, 3);
INSERT INTO projects (title, status, budget_allocated, department_id) VALUES ('Q4 Financial Audit', 'Not Started', 100000, 4);
INSERT INTO projects (title, status, budget_allocated, department_id) VALUES ('New Market Expansion', 'Active', 800000, 5);

INSERT INTO tasks (project_id, assigned_to, description, completion_percentage, severity_level) VALUES (1, 1, 'Database Schema Design', 100, 5);
INSERT INTO tasks (project_id, assigned_to, description, completion_percentage, severity_level) VALUES (1, 2, 'API Implementation', 50, 4);
INSERT INTO tasks (project_id, assigned_to, description, completion_percentage, severity_level) VALUES (2, 3, 'Draft Content Strategy', 20, 3);
INSERT INTO tasks (project_id, assigned_to, description, completion_percentage, severity_level) VALUES (3, 4, 'Onboarding Module', 80, 2);
INSERT INTO tasks (project_id, assigned_to, description, completion_percentage, severity_level) VALUES (5, 1, 'Market Data Analysis', 10, 5);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Schema looks solid.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Need to finish by Friday.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Waiting for marketing budget approval.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'HR requirements updated.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Please prioritize this.');

ALTER TABLE employees ADD COLUMN seniority_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT now();
ALTER TABLE employees ADD COLUMN internal_phone_extension INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE employees ADD COLUMN clearance_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;