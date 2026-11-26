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
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 3000000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 4000000, 'Paris');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 95000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-22', 2, 88000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', '2021-03-10', 1, 105000, 'Engineering Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Bob', 'Brown', 'bob.brown@example.com', '2018-11-01', 3, 75000, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', '2022-07-20', 4, 110000, 'Financial Analyst');

INSERT INTO projects (project_name, start_date, department_id, status, priority) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, department_id, status, priority) VALUES ('Brand Refresh', '2023-02-15', 2, 'Planned', 2);
INSERT INTO projects (project_name, start_date, department_id, status, priority) VALUES ('Payroll Audit', '2023-03-01', 4, 'Active', 1);
INSERT INTO projects (project_name, start_date, department_id, status, priority) VALUES ('Employee Training', '2023-04-10', 3, 'Not Started', 3);
INSERT INTO projects (project_name, start_date, department_id, status, priority) VALUES ('Office Expansion', '2023-05-01', 5, 'Planning', 2);

INSERT INTO tasks (project_id, assigned_to, title, description, complexity_score) VALUES (1, 1, 'Setup Database', 'Configure Postgres clusters', 5);
INSERT INTO tasks (project_id, assigned_to, title, description, complexity_score) VALUES (1, 3, 'Architecture Review', 'Design system schema', 8);
INSERT INTO tasks (project_id, assigned_to, title, description, complexity_score) VALUES (2, 2, 'Logo Design', 'Update branding assets', 4);
INSERT INTO tasks (project_id, assigned_to, title, description, complexity_score) VALUES (3, 5, 'Fiscal Reconciliation', 'Check Q1 records', 9);
INSERT INTO tasks (project_id, assigned_to, title, description, complexity_score) VALUES (4, 4, 'Draft Syllabus', 'Create training docs', 3);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 3, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Creative Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Financial Auditor');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'Trainer');

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Software Engineer';
UPDATE projects SET status = 'Completed' WHERE project_id = 5;
UPDATE tasks SET completed = TRUE WHERE task_id = 1;
UPDATE departments SET budget = budget + 100000 WHERE name = 'Engineering';
UPDATE employees SET active = FALSE WHERE email = 'bob.brown@example.com';

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 3, 'Looks good so far.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Need more resources for this.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Design approved by stakeholders.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Training will commence next Monday.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Waiting for permit approval.');

ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_DATE;

GRANT manager_role TO analyst_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO analyst_user;