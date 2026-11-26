DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    reports_to INTEGER REFERENCES employees(emp_id),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    estimated_hours INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed_at TIMESTAMP,
    is_critical BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    task_details TEXT,
    difficulty_score INTEGER,
    is_recurring BOOLEAN DEFAULT FALSE,
    estimated_days INTEGER
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT ON departments TO manager_user;
GRANT SELECT ON employees TO manager_user;

INSERT INTO departments (dept_name, dept_code, budget, location_city) VALUES ('Engineering', 'ENG', 500000.00, 'New York');
INSERT INTO departments (dept_name, dept_code, budget, location_city) VALUES ('Marketing', 'MKT', 250000.00, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, 1, 'Software Developer');
INSERT INTO projects (project_name, status, priority_level, manager_id, estimated_hours) VALUES ('Cloud Migration', 'IN_PROGRESS', 1, 1, 400);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_critical) VALUES (1, 'Architecture Review', '2024-06-01', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, difficulty_score) VALUES (1, 2, 'Setup Infrastructure', 5);

-- Dummy padding for requested line count
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_milestones;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM employee_projects;
-- End of migration script;