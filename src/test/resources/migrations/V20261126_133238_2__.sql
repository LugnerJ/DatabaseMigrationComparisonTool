DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name TEXT NOT NULL,
    location_city TEXT,
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    branch_code CHAR(5) UNIQUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    dept_name TEXT NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    status_code TEXT,
    due_date TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_branches TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_staff TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON company_branches TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON department_staff TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO company_branches (branch_name, location_city, branch_code) VALUES ('Main Office', 'New York', 'NY001');
INSERT INTO company_branches (branch_name, location_city, branch_code) VALUES ('Tech Hub', 'San Francisco', 'SF002');
INSERT INTO company_branches (branch_name, location_city, branch_code) VALUES ('Support Center', 'Austin', 'TX003');

INSERT INTO departments (branch_id, dept_name, budget_limit) VALUES (1, 'Administration', 500000.00);
INSERT INTO departments (branch_id, dept_name, budget_limit) VALUES (2, 'Development', 1200000.00);
INSERT INTO departments (branch_id, dept_name, budget_limit) VALUES (2, 'Quality Assurance', 750000.00);

INSERT INTO department_staff (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'Manager');
INSERT INTO department_staff (dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 120000, 'Lead Developer');
INSERT INTO department_staff (dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Bob', 'Brown', 'bob.brown@corp.com', 95000, 'Developer');

INSERT INTO projects (dept_id, project_title, priority_level) VALUES (2, 'Cloud Migration', 1);
INSERT INTO projects (dept_id, project_title, priority_level) VALUES (2, 'AI Integration', 2);

INSERT INTO project_members (project_id, staff_id, role_description, hours_allocated) VALUES (1, 2, 'Project Lead', 40);
INSERT INTO project_members (project_id, staff_id, role_description, hours_allocated) VALUES (1, 3, 'Backend Dev', 35);

INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (1, 'Setup DB', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (1, 'Review API', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (2, 'Research Models', 'PENDING');

ALTER TABLE department_staff ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN project_status TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE company_branches ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE company_branches ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE department_staff ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;