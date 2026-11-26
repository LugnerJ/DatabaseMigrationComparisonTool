DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active',
    last_updated TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employee_details(id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG01', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Human Resources', 'HR01', 100000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT01', 250000.00);

INSERT INTO employee_details (dept_id, full_name, email, hire_date, salary) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-15', 95000);
INSERT INTO employee_details (dept_id, full_name, email, hire_date, salary) VALUES (1, 'Bob Jones', 'bob@company.com', '2021-03-22', 85000);
INSERT INTO employee_details (dept_id, full_name, email, hire_date, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', '2019-06-10', 75000);

INSERT INTO projects (name, description, start_date, end_date, manager_id, priority_level) VALUES ('Database Migration', 'Migrate legacy data to PostgreSQL 16', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (name, description, start_date, end_date, manager_id, priority_level) VALUES ('Mobile App Redesign', 'Modernize the mobile user experience', '2023-05-01', '2024-05-01', 2, 2);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'UI Designer');

INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, estimated_hours, actual_hours, due_date) VALUES (1, 2, 'Schema Design', 'Create core tables', 40, 35, '2023-02-01 17:00:00+00');
INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, estimated_hours, actual_hours, due_date) VALUES (1, 2, 'Data Import', 'Script data loading', 20, 15, '2023-03-01 17:00:00+00');
INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, estimated_hours, actual_hours, due_date) VALUES (2, 2, 'Mockups', 'Design UI mockups', 60, 50, '2023-06-01 17:00:00+00');

ALTER TABLE departments ADD COLUMN internal_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

UPDATE departments SET internal_contact_id = 1 WHERE dept_code = 'ENG01';
UPDATE employee_details SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE projects SET budget_estimate = 50000.00 WHERE name = 'Database Migration';
UPDATE project_tasks SET priority = 'HIGH' WHERE task_title = 'Schema Design';

SELECT * FROM departments;
SELECT * FROM employee_details;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM project_tasks;

COMMENT ON TABLE departments IS 'Department information for enterprise org structure';
COMMENT ON TABLE employee_details IS 'Detailed HR information for all staff members';
COMMENT ON TABLE projects IS 'Active projects and their management details';
COMMENT ON TABLE project_tasks IS 'Task breakdown per project';

CREATE TABLE audit_log_temp (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(50),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50)
);

INSERT INTO audit_log_temp (event_name, affected_table) VALUES ('INITIAL_MIGRATION', 'SYSTEM_CORE');
INSERT INTO audit_log_temp (event_name, affected_table) VALUES ('SCHEMA_INITIALIZATION', 'ALL_TABLES');

DROP TABLE audit_log_temp;