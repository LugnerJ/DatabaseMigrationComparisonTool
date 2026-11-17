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
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'San Francisco');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 88000, 'Software Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 75000, 'Marketing Specialist');

INSERT INTO projects (department_id, name, description, start_date, budget_allocation, status) VALUES (1, 'Cloud Migration', 'Migrate legacy infrastructure to AWS', '2023-06-01', 500000, 'In Progress');
INSERT INTO projects (department_id, name, description, start_date, budget_allocation, status) VALUES (2, 'Q4 Campaign', 'Annual marketing push', '2023-09-01', 250000, 'Planned');

INSERT INTO tasks (project_id, assigned_employee_id, title, priority, estimated_hours, actual_hours, completed) VALUES (1, 1, 'Setup VPC', 1, 40, 35, TRUE);
INSERT INTO tasks (project_id, assigned_employee_id, title, priority, estimated_hours, actual_hours, completed) VALUES (1, 2, 'Database Migration', 1, 80, 0, FALSE);

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'VPC setup finished ahead of schedule.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Database migration is currently blocked by access issues.');

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 'Lead Architect', '2023-06-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 2, 'Developer', '2023-06-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (2, 3, 'Campaign Manager', '2023-09-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);