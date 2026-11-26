DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT ON employees TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO employee_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Design', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 150000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('David', 'Davis', 'david@company.com', 3, '2022-06-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Eve', 'Evans', 'eve@company.com', 2, '2023-01-20');

INSERT INTO projects (title, description, deadline, department_id) VALUES ('Cloud Migration', 'Move servers to AWS', '2024-12-31', 1);
INSERT INTO projects (title, description, deadline, department_id) VALUES ('Rebrand', 'Update visual identity', '2024-09-30', 2);
INSERT INTO projects (title, description, deadline, department_id) VALUES ('Q3 Campaign', 'Marketing strategy', '2024-10-15', 3);

INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Setup VPC', 1, 'In Progress', 1);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Database migration', 2, 'Pending', 2);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'Logo design', 1, 'Completed', 3);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (3, 'Ad campaign', 3, 'Pending', 4);

INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Initial setup started', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (2, 'Waiting for credentials', 2);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (3, 'Logo approved', 3);

INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (1, 1, 'Lead', '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (2, 1, 'Developer', '2024-01-05');
INSERT INTO project_assignments (employee_id, project_id, role, joined_date) VALUES (3, 2, 'Designer', '2024-02-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;