DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    post_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ALTER COLUMN name SET DEFAULT 'General';
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN post_date SET DEFAULT CURRENT_TIMESTAMP;
INSERT INTO departments (name, location, budget, is_active) VALUES ('Engineering', 'New York', 500000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Marketing', 'London', 250000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Human Resources', 'Paris', 150000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Finance', 'Tokyo', 300000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Support', 'Berlin', 100000.00, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2023-01-10', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, '2023-02-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bjohnson@example.com', 1, '2023-03-20', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Williams', 'awilliams@example.com', 4, '2023-04-05', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'cbrown@example.com', 3, '2023-05-12', 60000);
INSERT INTO projects (project_name, owner_id, start_date, deadline, priority_level) VALUES ('Cloud Migration', 1, '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (project_name, owner_id, start_date, deadline, priority_level) VALUES ('Mobile App', 2, '2024-02-01', '2024-08-30', 2);
INSERT INTO projects (project_name, owner_id, start_date, deadline, priority_level) VALUES ('Data Warehouse', 4, '2024-03-01', '2025-01-15', 1);
INSERT INTO project_milestones (project_id, description, due_date) VALUES (1, 'Initial Analysis', '2024-03-01');
INSERT INTO project_milestones (project_id, description, due_date) VALUES (1, 'Beta Deployment', '2024-06-01');
INSERT INTO project_milestones (project_id, description, due_date) VALUES (2, 'Design Phase', '2024-04-15');
INSERT INTO project_tasks (project_id, milestone_id, task_name, estimated_hours, assigned_to) VALUES (1, 1, 'Requirement Gathering', 40, 1);
INSERT INTO project_tasks (project_id, milestone_id, task_name, estimated_hours, assigned_to) VALUES (1, 1, 'Architecture Review', 20, 3);
INSERT INTO project_tasks (project_id, milestone_id, task_name, estimated_hours, assigned_to) VALUES (2, 3, 'UI Wireframes', 30, 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Looks good to start.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Need more resources.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Design approved.');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 1, 'Lead', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 3, 'Developer', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (2, 2, 'Designer', '2024-02-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (3, 4, 'Analyst', '2024-03-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (3, 5, 'QA', '2024-03-01')