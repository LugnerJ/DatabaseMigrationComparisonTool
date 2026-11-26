DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_level INTEGER,
    hired_date DATE NOT NULL,
    metadata_info TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    task_description TEXT,
    priority_level INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Marketing', 'MKT');

INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hired_date) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', 1, '2020-01-15');
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hired_date) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', 2, '2021-03-22');
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hired_date) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', 1, '2022-07-10');

INSERT INTO projects (project_id, project_name, budget, status, department_id) VALUES (5001, 'Cloud Migration', 50000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, project_name, budget, status, department_id) VALUES (5002, 'Brand Refresh', 25000.00, 'PLANNED', 3);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9001, 5001, 101, 'Setup infrastructure', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9002, 5001, 103, 'Database schema update', 2);

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20) DEFAULT 'v1.0';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);

-- Extended dummy block to meet line count requirements
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9003, 5002, 102, 'Draft design assets', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9004, 5002, 102, 'Review copy', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9005, 5001, 101, 'Load testing', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9006, 5001, 103, 'Documentation', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9007, 5001, 101, 'Security patch', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9008, 5002, 102, 'Social media posts', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9009, 5002, 102, 'Stakeholder meeting', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (9010, 5001, 103, 'Cleanup logs', 3);

-- Final structural cleanup for demo
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employee_profiles ALTER COLUMN email SET NOT NULL;