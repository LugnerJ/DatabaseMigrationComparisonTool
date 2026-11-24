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
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    phone_number VARCHAR(20)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    base_salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(150),
    middle_name VARCHAR(100),
    internal_code VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(300) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    details TEXT,
    department_id INTEGER REFERENCES departments(department_id),
    progress_percentage INTEGER DEFAULT 0,
    internal_reference VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(300) NOT NULL,
    workflow_state VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER,
    complexity_level INTEGER DEFAULT 1,
    priority_label VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'San Francisco', 300000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, base_salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, base_salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Junior Dev');
INSERT INTO projects (project_name, start_date, end_date, priority, details, department_id) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 'Move internal servers to AWS', 1);
INSERT INTO tasks (project_id, assigned_to, task_name, workflow_state, due_date, estimated_hours) VALUES (1, 1, 'Architecture Design', 'In Progress', '2023-08-01', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial design complete.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Chicago', 150000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, base_salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2022-01-10', 70000, 'Marketing Lead');
INSERT INTO projects (project_name, start_date, end_date, priority, details, department_id) VALUES ('Global Launch', '2023-09-01', '2024-09-01', 2, 'Launch marketing campaign globally', 2);
INSERT INTO tasks (project_id, assigned_to, task_name, workflow_state, due_date, estimated_hours) VALUES (2, 3, 'Campaign Planning', 'To Do', '2023-10-01', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Need to align with stakeholders');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Manager');
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(300)