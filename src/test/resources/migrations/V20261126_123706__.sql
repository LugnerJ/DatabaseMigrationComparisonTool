DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    position_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, position_title) 
VALUES (1, 'Alice', 'Smith', 'alice.s@corp.com', 85000, '2020-01-15', 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, position_title) 
VALUES (1, 'Bob', 'Jones', 'bob.j@corp.com', 75000, '2021-03-22', 'Junior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, position_title) 
VALUES (2, 'Charlie', 'Brown', 'charlie.b@corp.com', 60000, '2019-11-01', 'HR Specialist');

INSERT INTO projects (department_id, name, description, start_date, priority_level) 
VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 1);
INSERT INTO projects (department_id, name, description, start_date, priority_level) 
VALUES (1, 'API Refactoring', 'Clean up legacy codebase', '2023-06-01', 2);

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) 
VALUES (1, 1, 'Setup VPC', 'In Progress', 20);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) 
VALUES (1, 2, 'Deploy Database', 'Pending', 40);

INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 1, 'Starting the infrastructure setup.');
INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 2, 'Wait for DB credentials.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('projects', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('tasks', 1, 'INSERT', 'admin');

ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN position_title TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE audit_logs ALTER COLUMN action_type TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN role TYPE VARCHAR(150)