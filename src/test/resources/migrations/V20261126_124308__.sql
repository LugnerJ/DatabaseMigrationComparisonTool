DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_comments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS app_user_1;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_comments (
    comment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    assigned_by INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER app_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON project_comments TO analyst_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT ALL PRIVILEGES ON task_comments TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;
GRANT ALL PRIVILEGES ON project_comments TO manager_role;

GRANT manager_role TO app_user_1;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 80000, '2020-01-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 85000, '2019-05-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 2, 70000, '2021-02-20');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Brown', 'bob.b@company.com', 3, 60000, '2022-03-01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, 75000, '2020-11-12');

INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Global Launch', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Benefit Review', '2023-02-01', '2023-05-01', 'Completed', 3);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Q3 Sales Push', '2023-07-01', '2023-09-30', 'Active', 4);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Efficiency Audit', '2023-04-01', '2023-10-01', 'Active', 5);

INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (2, 3, 'Campaign Manager');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (3, 4, 'HR Analyst');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (4, 5, 'Sales Lead');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Database Refactor', 'Move legacy schema', 1, '2023-06-01');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Network Setup', 'Configure VPC', 2, '2023-07-01');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Ad Creative Design', 'Design branding', 1, '2023-08-01');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (3, 'Review Policy', 'Review policies', 3, '2023-04-15');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (4, 'Lead Generation', 'Contact clients', 1, '2023-08-30');

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Refactoring progress');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Waiting on approval');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 1, 'Hardware delay');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 4, 'Policy reviews on track');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 5, 'Pipeline strong');

INSERT INTO project_comments (project_id, employee_id, comment_text) VALUES (1, 1, 'Project kick-off meeting');
INSERT INTO project_comments (project_id, employee_id, comment_text) VALUES (2, 3, 'Initial creative brief ready');

INSERT INTO project_assignments (task_id, assigned_to, assigned_by) VALUES (1, 1, 2);
INSERT INTO project_assignments (task_id, assigned_to, assigned_by) VALUES (2, 2, 1);
INSERT INTO project_assignments (task_id, assigned_to, assigned_by) VALUES (3, 3, 3);
INSERT INTO project_assignments (task_id, assigned_to, assigned_by) VALUES (4, 4, 4);
INSERT INTO project_assignments (task_id, assigned_to, assigned_by) VALUES (5, 5, 5);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'HQ';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ALTER COLUMN comment_text SET DEFAULT '';
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP