DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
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
    status VARCHAR(50) DEFAULT 'TODO'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Customer Support', 'CS');
INSERT INTO departments (name, code) VALUES ('Data Science', 'DS');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-02-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2021-11-30');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Frank', 'Miller', 'frank@company.com', 5, '2020-08-12');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Grace', 'Taylor', 'grace@company.com', 6, '2018-04-05');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Hank', 'Moore', 'hank@company.com', 7, '2023-01-20');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Ivy', 'Anderson', 'ivy@company.com', 8, '2019-09-14');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jack', 'Thomas', 'jack@company.com', 9, '2022-12-05');

INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Alpha Phase', 100000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Beta Phase', 250000.00, '2023-06-01', 2);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Gamma Phase', 50000.00, '2024-01-01', 6);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Delta Phase', 75000.00, '2024-02-01', 4);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Epsilon Phase', 120000.00, '2024-03-01', 5);

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Requirement Analysis', 'Analyze user requirements', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Database Schema', 'Design the schema', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Frontend Mockups', 'Create initial design', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'API Integration', 'Integrate internal endpoints', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Security Audit', 'Review security protocols', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (4, 'Market Research', 'Competitive analysis', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (5, 'Cloud Migration', 'Move data to cloud', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (5, 'Monitoring Setup', 'Configure metrics', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Load Testing', 'Test system limits', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (4, 'SEO Optimization', 'Improve organic reach', 1);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 6, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 4, 'Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 5, 'DevOps');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 1, 'Consultant');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 8, 'Researcher');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 9, 'Consultant');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 10, 'Support');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN internal_note BOOLEAN;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;