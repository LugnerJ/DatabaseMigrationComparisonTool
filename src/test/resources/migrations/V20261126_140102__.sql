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
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 500000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000.00);

INSERT INTO projects (project_id, project_name, start_date, status, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, status, priority_level) VALUES (5002, 'Brand Overhaul', '2023-02-15', 'Planning', 2);

INSERT INTO tasks (task_id, project_id, assigned_to, title, description) VALUES (9001, 5001, 101, 'Setup Load Balancers', 'Configure AWS load balancers for production environment.');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description) VALUES (9002, 5001, 102, 'Database Schema Update', 'Prepare the schema for microservices migration.');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description) VALUES (9003, 5002, 103, 'Social Media Campaign', 'Draft copy for the summer social media push.');

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 9001, 102, 'Working on the security groups now.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 9001, 101, 'Great, let me know when ready.');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, hours_allocated) VALUES (1, 5001, 101, 'Lead Engineer', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, hours_allocated) VALUES (2, 5001, 102, 'DBA', 120);

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_project_priority ON projects(priority_level);
CREATE INDEX idx_salary_range ON employees(salary);
CREATE INDEX idx_hire_date ON employees(hire_date);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_task_deadline ON tasks(deadline);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;