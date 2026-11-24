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
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    employment_date DATE NOT NULL,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    lead_employee_id INTEGER REFERENCES employees(id),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assignment_start_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, employment_date, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 5);
INSERT INTO employees (department_id, first_name, last_name, email, employment_date, salary_grade) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 4);
INSERT INTO employees (department_id, first_name, last_name, email, employment_date, salary_grade) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-11-05', 3);

INSERT INTO projects (name, lead_employee_id, start_date, deadline, priority_level, project_status, budget_allocation) VALUES ('Alpha', 1, '2023-01-01', '2024-01-01', 1, 'In Progress', 50000.00);
INSERT INTO projects (name, lead_employee_id, start_date, deadline, priority_level, project_status, budget_allocation) VALUES ('Beta', 2, '2023-06-01', '2025-06-01', 2, 'Planning', 75000.00);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours, completion_percentage, severity_score) VALUES (1, 'Architecture Design', 'Create high-level design', 1, '2023-05-01', 40, 100, 5);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours, completion_percentage, severity_score) VALUES (1, 'Database Schema', 'Define relational tables', 2, '2023-06-01', 80, 50, 4);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours, completion_percentage, severity_score) VALUES (2, 'Initial Research', 'Market analysis report', 3, '2023-08-01', 20, 10, 2);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial design looks great.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Approved by lead.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Needs more index optimization.', 1);

INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_start_date, is_lead) VALUES (1, 1, 'Lead Architect', '2023-01-01', TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_start_date, is_lead) VALUES (2, 1, 'Backend Developer', '2023-01-01', FALSE);
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_start_date, is_lead) VALUES (3, 2, 'Researcher', '2023-06-01', FALSE);