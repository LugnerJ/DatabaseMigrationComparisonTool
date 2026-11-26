DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Berlin', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'Wilson', 'bob.wilson@corp.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@corp.com', 80000);

INSERT INTO projects (name, start_date, manager_id) VALUES ('Alpha Phase', '2023-01-01', 1);
INSERT INTO projects (name, start_date, manager_id) VALUES ('Beta Release', '2023-06-01', 2);
INSERT INTO projects (name, start_date, manager_id) VALUES ('Gamma Deployment', '2023-09-01', 1);

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize primary cluster', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Schema Migration', 'Convert legacy tables', 4);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'API Design', 'Define REST endpoints', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Auth Integration', 'Connect to SSO', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Frontend Boilerplate', 'Setup React environment', 2);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Good job.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Needs more review.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'HR Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Marketer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary TYPE INTEGER;
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE employees RENAME COLUMN email TO contact_address;
ALTER TABLE projects RENAME COLUMN manager_id TO lead_employee_id;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN flag_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);