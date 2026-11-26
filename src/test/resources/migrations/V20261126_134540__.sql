DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SAL001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN001');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 'Senior Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2020-05-15', 'System Architect');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title) VALUES (2, 'Mike', 'Johnson', 'mike.johnson@corp.com', '2021-02-10', 'Account Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title) VALUES (3, 'Sarah', 'Williams', 'sarah.williams@corp.com', '2021-08-20', 'Content Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title) VALUES (5, 'Robert', 'Brown', 'robert.brown@corp.com', '2022-03-05', 'Financial Analyst');

INSERT INTO projects (project_name, budget, start_date) VALUES ('Cloud Migration', 50000.00, '2023-01-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Marketing Campaign', 20000.00, '2023-02-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('HR System Upgrade', 15000.00, '2023-03-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Finance Dashboard', 30000.00, '2023-04-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Quarterly Audit', 5000.00, '2023-05-01');

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Initial Analysis', '2023-02-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Data Migration', '2023-04-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Campaign Launch', '2023-03-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Pilot Phase', '2023-05-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (4, 'Prototype Development', '2023-06-01');

INSERT INTO project_tasks (milestone_id, task_description, priority, estimated_hours) VALUES (1, 'Review Current Infrastructure', 1, 20);
INSERT INTO project_tasks (milestone_id, task_description, priority, estimated_hours) VALUES (1, 'Cloud Cost Estimation', 2, 10);
INSERT INTO project_tasks (milestone_id, task_description, priority, estimated_hours) VALUES (2, 'Database Migration Strategy', 1, 40);
INSERT INTO project_tasks (milestone_id, task_description, priority, estimated_hours) VALUES (3, 'Ad Creative Production', 1, 30);
INSERT INTO project_tasks (milestone_id, task_description, priority, estimated_hours) VALUES (4, 'Requirements Gathering', 2, 15);
INSERT INTO project_tasks (milestone_id, task_description, priority, estimated_hours) VALUES (5, 'Frontend Dashboard Build', 1, 50);

INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (2, 1, 'Architect');
INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (3, 2, 'Sales Lead');
INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (4, 2, 'Marketing Lead');
INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (5, 4, 'Financial Oversight');

ALTER TABLE departments ADD COLUMN internal_note VARCHAR(500);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50) DEFAULT 'open';
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;