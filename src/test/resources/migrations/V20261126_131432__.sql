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
    location VARCHAR(100),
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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Chicago');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', '2019-11-01', 70000);

INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 1, 'In Progress');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Website Redesign', '2023-06-01', '2023-12-31', 2, 'Planning');

INSERT INTO tasks (project_id, title, description, due_date, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network infrastructure', '2023-02-01', 40);
INSERT INTO tasks (project_id, title, description, due_date, estimated_hours) VALUES (1, 'Migrate DB', 'Move data to RDS', '2023-03-01', 80);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the network config');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good to me');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Database Admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);