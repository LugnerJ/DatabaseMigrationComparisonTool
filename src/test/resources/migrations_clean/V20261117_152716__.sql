DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_head_id INTEGER,
    office_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_level INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN,
    work_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_score INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE(completion_percentage) ON project_tasks TO employee_role;

GRANT manager_role TO alice_user;
GRANT employee_role TO bob_user;

INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 5000000, 'Building A', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 2000000, 'Building B', '2020-06-15');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2021-02-01', 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2022-03-10', 'Developer');

INSERT INTO projects (title, description, start_date, budget_allocated, priority_score, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2023-01-01', 150000, 10, 1, 'In Progress');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, due_date, completion_percentage) VALUES (1, 'Database Schema Design', 40, 2, '2023-02-15', 50);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, location, established_date, internal_code) VALUES ('HR', 800000, 'Building C', '2019-11-12', 'HR-DEPT');
INSERT INTO departments (name, budget, location, established_date, internal_code) VALUES ('Sales', 1200000, 'Building D', '2018-05-20', 'SLS-DEPT');
INSERT INTO departments (name, budget, location, established_date, internal_code) VALUES ('Finance', 3000000, 'Building A', '2020-08-01', 'FIN-DEPT');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, middle_name) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2023-04-01', 'Manager', 'A');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, middle_name) VALUES ('Diana', 'Prince', 'diana@example.com', 3, '2023-05-15', 'Analyst', 'B');

INSERT INTO projects (title, description, start_date, budget_allocated, priority_score, manager_id, status, version_tag) VALUES ('Market Research', 'Global market analysis', '2023-06-01', 50000, 8, 1, 'Planning', 'v1.0');
INSERT INTO projects (title, description, start_date, budget_allocated, priority_score, manager_id, status, version_tag) VALUES ('Budget Review', 'Q3 financial report', '2023-07-01', 20000, 9, 1, 'Initiated', 'v0.9');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, due_date, completion_percentage, priority_label) VALUES (1, 'API Integration', 60, 2, '2023-03-01', 10, 'High');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, due_date, completion_percentage, priority_label) VALUES (2, 'Data Collection', 100, 3, '2023-08-01', 0, 'Medium');

INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary_role) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary_role) VALUES (1, 2, 'Backend Developer', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary_role) VALUES (2, 3, 'Lead Analyst', TRUE);

ALTER TABLE employees ALTER COLUMN is_remote SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_employee ON project_tasks(assigned_to);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO manager_role, employee_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;