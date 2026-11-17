DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER
);

CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category VARCHAR(50),
    tags TEXT[],
    last_updated TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE departments, employees, projects, project_tasks, project_assignments, project_metadata TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'San Francisco', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Boston', 750000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Austin', 150000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000, 'Active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 72000, 'Active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'David', 'Wilson', 'david@company.com', '2022-06-10', 65000, 'Active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'Eve', 'Davis', 'eve@company.com', '2018-08-30', 105000, 'Active');

INSERT INTO projects (name, start_date, end_date, manager_id, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (name, start_date, end_date, manager_id, priority) VALUES ('Data Pipeline', '2023-02-01', '2023-08-01', 2, 2);
INSERT INTO projects (name, start_date, end_date, manager_id, priority) VALUES ('Web Redesign', '2023-03-15', '2023-09-15', 3, 3);
INSERT INTO projects (name, start_date, end_date, manager_id, priority) VALUES ('AI Research', '2023-04-01', '2024-04-01', 5, 1);
INSERT INTO projects (name, start_date, end_date, manager_id, priority) VALUES ('Mobile App', '2023-05-01', '2023-11-01', 1, 2);

INSERT INTO project_metadata (project_id, category, tags, last_updated) VALUES (1, 'IT', ARRAY['cloud', 'aws'], CURRENT_TIMESTAMP);
INSERT INTO project_metadata (project_id, category, tags, last_updated) VALUES (2, 'Data', ARRAY['sql', 'python'], CURRENT_TIMESTAMP);
INSERT INTO project_metadata (project_id, category, tags, last_updated) VALUES (3, 'Design', ARRAY['css', 'html'], CURRENT_TIMESTAMP);
INSERT INTO project_metadata (project_id, category, tags, last_updated) VALUES (4, 'AI', ARRAY['nlp', 'ml'], CURRENT_TIMESTAMP);
INSERT INTO project_metadata (project_id, category, tags, last_updated) VALUES (5, 'Mobile', ARRAY['ios', 'android'], CURRENT_TIMESTAMP);

INSERT INTO project_tasks (project_id, title, description, due_date, completed) VALUES (1, 'Setup VPC', 'Define subnets and routing', '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, description, due_date, completed) VALUES (1, 'Database Migration', 'Move RDS instances', '2023-03-01', FALSE);
INSERT INTO project_tasks (project_id, title, description, due_date, completed) VALUES (2, 'Define Schema', 'Create staging tables', '2023-02-15', TRUE);
INSERT INTO project_tasks (project_id, title, description, due_date, completed) VALUES (3, 'Wireframe', 'Complete UI mockups', '2023-04-01', FALSE);
INSERT INTO project_tasks (project_id, title, description, due_date, completed) VALUES (4, 'Training', 'Train BERT model', '2023-06-01', FALSE);

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 2, 'Data Engineer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (3, 3, 'UI Designer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (4, 5, 'Lead Researcher');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN isActive BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);